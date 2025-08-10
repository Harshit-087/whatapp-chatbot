# 📱 WhatsApp Chatbot (n8n Project)

A simple WhatsApp chatbot built with **Node.js** and **Twilio API**, containerized with **Docker**, and deployable on **Render**.

---

## 🚀 Features
- Responds to WhatsApp messages automatically
- Uses **Twilio WhatsApp API** for messaging
- Easily deployable to **Render**
- Environment variables for secure configuration

---

## 🛠️ Tech Stack
- **Node.js**
- **Express.js**
- **Twilio API**
- **Docker**
- **Render** (for deployment)

---

## 📂 Project Structure
```
n8n_project/
│-- Dockerfile
│-- docker-compose.yml
│-- package.json
│-- server.js (or app.js)
│-- .gitignore
│-- README.md
```

---

## ⚙️ Environment Variables

This project requires the following environment variables:

| Variable Name         | Description                              |
|-----------------------|------------------------------------------|
| `TWILIO_ACCOUNT_SID`  | Your Twilio account SID                  |
| `TWILIO_AUTH_TOKEN`   | Your Twilio auth token                   |
| `TWILIO_PHONE_NUMBER` | Your Twilio WhatsApp phone number        |
| `PORT`                | Port on which the app runs (default 3000)|

📌 **Important:** Never commit `.env` to GitHub. Add it to `.gitignore` and store secrets in Render’s Environment Variables panel.

---

## 💻 Running Locally

### 1️⃣ Clone the repo
```bash
git clone https://github.com/Harshit-087/whatapp-chatbot.git
cd whatapp-chatbot
```

### 2️⃣ Create `.env` file
```
TWILIO_ACCOUNT_SID=your_sid_here
TWILIO_AUTH_TOKEN=your_token_here
TWILIO_PHONE_NUMBER=whatsapp:+1234567890
PORT=3000
```

### 3️⃣ Run with Docker
```bash
docker-compose up --build
```
App will be available at: `http://localhost:3000`

---

## ☁️ Deploying to Render

1. Push your code to **GitHub**
2. Go to **Render Dashboard**
3. Click **New +** → **Web Service**
4. Connect your GitHub repo
5. Choose **Docker** as environment
6. Add **Environment Variables** in the Render dashboard
7. Deploy 🎉

---

## 📬 Twilio Setup

1. Create a **Twilio account** at [twilio.com](https://www.twilio.com/)
2. Enable **WhatsApp Sandbox** in Twilio
3. Get your **Account SID**, **Auth Token**, and **WhatsApp Number**
4. Add them as environment variables in `.env` (locally) or Render

---

## 👨‍💻 Author
**Harshit** – Made with ❤️ for learning and automation.
