# 📦 QuickShip - Freight Quote Platform

A modern, customer-facing freight quoting platform that allows customers to get instant shipping quotes and compare prices across multiple carriers (DHL, FedEx, UPS).

## 🚀 Features

### Customer-Facing
- **Instant Quote Generation** - Enter origin, destination, and package details to get instant quotes
- **International Support** - Ship to/from 20+ countries worldwide
- **Price Comparison** - See all available shipping options sorted by price
- **Speed vs Cost** - Clear "Cheapest" and "Fastest" badges to help customers choose
- **Easy Booking** - Simple contact form to request bookings

### Admin Dashboard
- **Quote Tracking** - View all customer quote requests in real-time
- **Analytics** - Track total quotes, daily quotes, and conversion rates
- **Customer Database** - Store and manage customer contact information
- **Status Management** - Track quote status (new, contacted, converted)

## 🛠 Tech Stack

- **Frontend**: Pure HTML5, CSS3, JavaScript (no dependencies)
- **Storage**: LocalStorage (MVP - will migrate to database in Phase 2)
- **Deployment**: Netlify/Vercel (auto-deploy from GitHub)

## 📁 Project Structure

```
quickship/
├── index.html          # Main application file
├── assets/            
│   ├── css/           # Future: Separated stylesheets
│   ├── js/            # Future: Separated JavaScript modules
│   └── images/        # Logo, icons, carrier logos
├── docs/              # Documentation
│   └── roadmap.html   # Development roadmap
├── README.md          # This file
├── netlify.toml       # Netlify deployment config
└── vercel.json        # Vercel deployment config
```

## 🚦 Getting Started

### Local Development

1. **Clone the repository**
   ```bash
   git clone https://github.com/BigSmallTech/QuickShip.git
   cd QuickShip
   ```

2. **Open in browser**
   - Simply open `index.html` in your web browser
   - Or use a local server:
   ```bash
   # Python 3
   python -m http.server 8000
   
   # Node.js (if you have npx)
   npx serve
   ```

3. **Access the application**
   - Customer view: `http://localhost:8000`
   - Admin panel: Click "Admin Login" in the header

### Deployment

#### Option 1: Netlify (Recommended for simplicity)

1. **Connect to Netlify**
   - Go to [netlify.com](https://netlify.com)
   - Click "Add new site" → "Import an existing project"
   - Connect your GitHub account
   - Select the `BigSmallTech/QuickShip` repository

2. **Deploy settings**
   - Build command: *(leave empty)*
   - Publish directory: `.` (root)
   - Click "Deploy site"

3. **Your site is live!**
   - Netlify will give you a URL like `quickship-abc123.netlify.app`
   - You can customize this in Site Settings → Domain Management

#### Option 2: Vercel

1. **Connect to Vercel**
   - Go to [vercel.com](https://vercel.com)
   - Click "Add New" → "Project"
   - Import the `BigSmallTech/QuickShip` repository

2. **Deploy**
   - Framework Preset: Other
   - Root Directory: `./`
   - Click "Deploy"

3. **Your site is live!**
   - Vercel provides a URL like `quickship.vercel.app`

#### Option 3: GitHub Pages

1. **Enable GitHub Pages**
   - Go to repository Settings → Pages
   - Source: Deploy from branch `main`
   - Folder: `/ (root)`
   - Save

2. **Access your site**
   - Available at `https://bigsmaltech.github.io/QuickShip`

## ⚙️ Configuration

### Updating Carrier Rates

Edit the `carriers` array in `index.html` (around line 650):

```javascript
const carriers = [
    {
        name: 'FedEx',
        service: 'Express',
        baseCost: 0.45,  // ← Update this ($ per lb)
        transitDays: 2,
        logo: 'FEDEX'
    },
    // ... more carriers
];
```

**How to calculate baseCost:**
1. Get your discounted rate from the carrier (e.g., $0.42/lb)
2. Set that as the `baseCost`
3. The code automatically adds 25% markup (editable on line 683)

### Customizing Your Markup

Find this line (around line 683):
```javascript
const finalPrice = basePrice * 1.25; // ← 1.25 = 25% markup
```

Change `1.25` to your desired markup:
- `1.20` = 20% markup
- `1.30` = 30% markup
- `1.15` = 15% markup

## 📊 Admin Panel Access

Click "Admin Login" in the header to access:
- Real-time quote dashboard
- Customer contact information
- Conversion tracking
- Quote history

**Note**: Currently no password protection (MVP). This will be added in Phase 2.

## 🗺 Development Roadmap

See `docs/roadmap.html` for the full development plan from MVP to full product.

**Current Phase**: MVP (Phase 1)
**Next Phase**: Enhanced Platform (user accounts, payment integration)

## 🔐 Security Notes (Important!)

### For Production Deployment:
1. **Add authentication** to admin panel before going live
2. **Move to backend storage** (MongoDB, PostgreSQL) - LocalStorage is temporary
3. **Validate all inputs** on server-side
4. **Use HTTPS** (both Netlify and Vercel provide this automatically)
5. **Add rate limiting** to prevent abuse

### Quick Security Fix (Temporary):
Add password protection to admin panel by updating the `toggleAdmin()` function:

```javascript
function toggleAdmin() {
    const password = prompt('Enter admin password:');
    if (password !== 'your-secure-password') {
        alert('Incorrect password');
        return;
    }
    // ... rest of function
}
```

## 🤝 Contributing

This is a private business project. If you have suggestions:
1. Create an issue describing the enhancement
2. Fork the repository
3. Create a feature branch
4. Submit a pull request

## 📞 Support

For questions or issues, contact the development team.

## 📄 License

Proprietary - All rights reserved by BigSmallTech

---

**Built with ❤️ for better freight shipping**
# QuickShip
