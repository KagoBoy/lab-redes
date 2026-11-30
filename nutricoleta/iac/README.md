# /iac – Implantação do NutriColeta

| Arquivo | Função |
| :--- | :--- |
| `docker-compose.yml` | 2 contêineres: aplicação (LimeSurvey 7 + Apache/PHP) e banco MariaDB 11.4, com volumes nomeados |
| `.env.example` | Modelo de configuração (copiar para `.env`) |
| `nginx/nutricoleta-demo.conf` | Nginx da demonstração na AWS: porta 80 e marca NutriColeta |
| `nginx/nutricoleta-lab.conf` | Nginx do laboratório: HTTPS e área administrativa restrita à equipe |
| `nginx/favicon.svg` | Ícone NutriColeta |
| `backup.sh` | Backup diário do banco e dos arquivos enviados |

```
Navegador ──80/443──> Nginx (marca, restrições) ──127.0.0.1:8080──> nutricoleta_app ──> nutricoleta_db
```

---

## A. Demonstração na AWS (nível gratuito)

### 1. Instância
EC2 → **Executar instâncias**: nome `nutricoleta-demo`, **Ubuntu Server 24.04 LTS**, **t2.micro**, par de chaves **vockey**, marcar **Permitir SSH** e **Permitir HTTP da Internet**, disco **20 GiB gp3**. Conectar por **EC2 Instance Connect** (usuário `ubuntu`).

### 2. Memória extra (obrigatória na t2.micro: LimeSurvey + MariaDB não cabem em 1 GB)
```bash
sudo dd if=/dev/zero of=/swapfile bs=1M count=2048
sudo chmod 600 /swapfile && sudo mkswap /swapfile && sudo swapon /swapfile
echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab
free -h
```

### 3. Docker
```bash
curl -fsSL https://get.docker.com | sudo sh
```

### 4. Repositório e `.env`
```bash
git clone https://github.com/SEU-USUARIO/SEU-REPOSITORIO.git ~/nutricoleta
cd ~/nutricoleta/iac
cp .env.example .env
sed -i \
 -e "s|^DB_PASSWORD=.*|DB_PASSWORD=$(openssl rand -hex 16)|" \
 -e "s|^DB_ROOT_PASSWORD=.*|DB_ROOT_PASSWORD=$(openssl rand -hex 16)|" \
 -e "s|^ADMIN_PASSWORD=.*|ADMIN_PASSWORD=Nutri2026|" \
 .env
```

### 5. Subir
```bash
sudo docker compose up -d
sudo docker compose logs -f app        # na primeira vez o banco é criado; sair com Ctrl+C
curl -sI http://127.0.0.1:8080/index.php/admin | head -1
```

### 6. Nginx com a marca NutriColeta
```bash
sudo apt update && sudo apt install -y nginx
sudo cp nginx/nutricoleta-demo.conf /etc/nginx/sites-available/nutricoleta
sudo mkdir -p /var/www/nutricoleta && sudo cp nginx/favicon.svg /var/www/nutricoleta/
sudo rm -f /etc/nginx/sites-enabled/default
sudo ln -sf /etc/nginx/sites-available/nutricoleta /etc/nginx/sites-enabled/nutricoleta
sudo nginx -t && sudo systemctl reload nginx
```

### 7. Idioma padrão em português
```bash
source .env
sudo docker exec nutricoleta_db mariadb -u root -p"$DB_ROOT_PASSWORD" "$DB_NAME" \
  -e "UPDATE lime_settings_global SET stg_value='pt-BR' WHERE stg_name='defaultlang'; UPDATE lime_users SET lang='pt-BR';"
```

### 8. Teste
Acessar `http://IP-PUBLICO/index.php/admin`, escolher **Português do Brasil**, entrar com `admin` e a senha do `.env`.

### 9. IP novo (quando o Learner Lab reiniciar)
Nada a reconfigurar: o sistema usa o endereço pelo qual é acessado. Basta atualizar o link no README, no manual e na landing page.

---

## B. Produção no laboratório

Servidor Ubuntu Server 24.04, IP `10.20.20.10`, VLAN 20 ([Projeto Lógico](../docs/02-projeto-logico.md)).

1. Docker e repositório como em A.3 e A.4, em `/opt/nutricoleta`.
2. `sudo docker compose up -d`.
3. Nginx com `nginx/nutricoleta-lab.conf` e certificado em `/etc/ssl/nutricoleta/`.
4. DNS no OPNsense: `nutricoleta.lean.lan → 10.20.20.10`; NAT da porta 443 pública para o servidor (regra 14).
5. Backup: `sudo crontab -e` → `0 2 * * * /opt/nutricoleta/iac/backup.sh`.
6. Firewall local:
   ```bash
   sudo ufw allow 80,443/tcp
   sudo ufw allow from 10.20.10.10 to any port 22 proto tcp
   sudo ufw enable
   ```

## Comandos úteis
| Ação | Comando |
| :--- | :--- |
| Status | `sudo docker compose ps` |
| Logs | `sudo docker compose logs -f app` |
| Reiniciar | `sudo docker compose restart` |
| Atualizar versão | `sudo docker compose pull && sudo docker compose up -d` |
