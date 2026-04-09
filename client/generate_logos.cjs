const fs = require('fs');
const crypto = require('crypto');

function uuidv4() {
  return crypto.randomUUID();
}

const brands = [
    ["Apple", "apple.com"], ["Google", "google.com"], ["Microsoft", "microsoft.com"],
    ["Amazon", "amazon.com"], ["Meta", "meta.com"], ["Facebook", "facebook.com"],
    ["Instagram", "instagram.com"], ["X (Twitter)", "x.com"], ["LinkedIn", "linkedin.com"],
    ["Snapchat", "snapchat.com"], ["TikTok", "tiktok.com"], ["Pinterest", "pinterest.com"],
    ["Reddit", "reddit.com"], ["Netflix", "netflix.com"], ["Spotify", "spotify.com"],
    ["Discord", "discord.com"], ["Twitch", "twitch.tv"], ["Dropbox", "dropbox.com"],
    ["Slack", "slack.com"], ["Zoom", "zoom.us"], ["Adobe", "adobe.com"],
    ["Salesforce", "salesforce.com"], ["Oracle", "oracle.com"], ["IBM", "ibm.com"],
    ["Intel", "intel.com"], ["AMD", "amd.com"], ["Nvidia", "nvidia.com"],
    ["Samsung", "samsung.com"], ["Sony", "sony.com"], ["LG", "lg.com"],
    ["HP", "hp.com"], ["Dell", "dell.com"], ["Lenovo", "lenovo.com"],
    ["Asus", "asus.com"], ["Acer", "acer.com"], ["Cisco", "cisco.com"],
    ["Airbnb", "airbnb.com"], ["Uber", "uber.com"], ["Lyft", "lyft.com"],
    ["DoorDash", "doordash.com"], ["Bumble", "bumble.com"], ["Tinder", "tinder.com"],
    ["YouTube", "youtube.com"], ["WhatsApp", "whatsapp.com"], ["Telegram", "telegram.org"],
    ["Notion", "notion.so"], ["Figma", "figma.com"], ["Canva", "canva.com"],
    ["Shopify", "shopify.com"], ["Stripe", "stripe.com"], ["PayPal", "paypal.com"],
    ["Square", "squareup.com"], ["Visa", "visa.com"], ["Mastercard", "mastercard.com"],
    ["American Express", "americanexpress.com"], ["Chase", "chase.com"], ["Bank of America", "bankofamerica.com"],
    ["Wells Fargo", "wellsfargo.com"], ["Capital One", "capitalone.com"],
    ["Tesla", "tesla.com"], ["Ford", "ford.com"], ["Chevrolet", "chevrolet.com"],
    ["Toyota", "toyota.com"], ["Honda", "honda.com"], ["Nissan", "nissan.com"],
    ["Subaru", "subaru.com"], ["Volkswagen", "vw.com"], ["BMW", "bmw.com"],
    ["Mercedes-Benz", "mercedes-benz.com"], ["Audi", "audi.com"], ["Porsche", "porsche.com"],
    ["Ferrari", "ferrari.com"], ["Lamborghini", "lamborghini.com"], ["Maserati", "maserati.com"],
    ["Hyundai", "hyundai.com"], ["Kia", "kia.com"], ["Volvo", "volvo.com"],
    ["Mazda", "mazda.com"], ["Lexus", "lexus.com"], ["Jeep", "jeep.com"],
    ["McDonald's", "mcdonalds.com"], ["Burger King", "bk.com"], ["Wendy's", "wendys.com"],
    ["Taco Bell", "tacobell.com"], ["KFC", "kfc.com"], ["Subway", "subway.com"],
    ["Domino's", "dominos.com"], ["Pizza Hut", "pizzahut.com"], ["Papa John's", "papajohns.com"],
    ["Starbucks", "starbucks.com"], ["Dunkin'", "dunkindonuts.com"], ["Chick-fil-A", "chick-fil-a.com"],
    ["Chipotle", "chipotle.com"], ["Panera Bread", "panerabread.com"], ["Coca-Cola", "coca-cola.com"],
    ["Pepsi", "pepsi.com"], ["Red Bull", "redbull.com"], ["Monster", "monsterenergy.com"],
    ["Walmart", "walmart.com"], ["Target", "target.com"], ["Costco", "costco.com"],
    ["Best Buy", "bestbuy.com"], ["Home Depot", "homedepot.com"], ["Lowe's", "lowes.com"],
    ["IKEA", "ikea.com"], ["Macy's", "macys.com"], ["Nordstrom", "nordstrom.com"],
    ["Sephora", "sephora.com"], ["Ulta", "ulta.com"], ["Gamestop", "gamestop.com"],
    ["Ebay", "ebay.com"], ["Etsy", "etsy.com"], ["Zillow", "zillow.com"],
    ["Nike", "nike.com"], ["Adidas", "adidas.com"], ["Puma", "puma.com"],
    ["Under Armour", "underarmour.com"], ["Reebok", "reebok.com"], ["Vans", "vans.com"],
    ["Converse", "converse.com"], ["Gucci", "gucci.com"], ["Louis Vuitton", "louisvuitton.com"],
    ["Prada", "prada.com"], ["Chanel", "chanel.com"],
    ["Hermes", "hermes.com"], ["Burberry", "burberry.com"], ["Zara", "zara.com"],
    ["H&M", "hm.com"], ["Uniqlo", "uniqlo.com"], ["Gap", "gap.com"],
    ["Levi's", "levi.com"], ["North Face", "thenorthface.com"], ["Patagonia", "patagonia.com"],
    ["Disney", "disney.com"], ["Warner Bros", "warnerbros.com"], ["Universal", "universalpictures.com"],
    ["Paramount", "paramount.com"], ["HBO", "hbo.com"], ["Hulu", "hulu.com"],
    ["Nintendo", "nintendo.com"], ["PlayStation", "playstation.com"], ["Xbox", "xbox.com"],
    ["EA (Electronic Arts)", "ea.com"], ["Ubisoft", "ubisoft.com"], ["Epic Games", "epicgames.com"],
    ["Blizzard", "blizzard.com"], ["Riot Games", "riotgames.com"], ["Marvel", "marvel.com"],
    ["DC Comics", "dccomics.com"],
    ["FedEx", "fedex.com"], ["UPS", "ups.com"], ["USPS", "usps.com"],
    ["Boeing", "boeing.com"], ["Airbus", "airbus.com"], ["SpaceX", "spacex.com"],
    ["NASA", "nasa.gov"]
];

const pack_id = uuidv4();

let sql_statements = [];

// Create Quiz Pack
sql_statements.push(`
INSERT INTO public.quiz_packs (id, title, description, category, image_url, question_count)
VALUES ('${pack_id}', 'Guess the Logo', 'Identify the famous brand from its logo alone! No words allowed!', 'Logos', 'https://logo.clearbit.com/apple.com?size=400', ${brands.length});
`);

for (const [brand_name, domain] of brands) {
    const question_id = uuidv4();
    const img_url = `https://logo.clearbit.com/${domain}?size=400`;
    
    // Create Question
    sql_statements.push(`
INSERT INTO public.questions (id, quiz_pack_id, question_text, question_type, image_url, time_limit, points, category, sort_order)
VALUES ('${question_id}', '${pack_id}', 'Which brand does this logo belong to?', 'multiple_choice', '${img_url}', 20, 1000, 'Logos', 0);
`);
    
    // Generate Answers
    let options = [brand_name];
    while (options.length < 4) {
        let wrong = brands[Math.floor(Math.random() * brands.length)][0];
        if (!options.includes(wrong)) {
            options.push(wrong);
        }
    }
            
    // Shuffle options
    options.sort(() => Math.random() - 0.5);
    
    for (const opt of options) {
        const is_correct = opt === brand_name ? "true" : "false";
        const answer_id = uuidv4();
        const safe_opt = opt.replace(/'/g, "''");
        
        sql_statements.push(`
INSERT INTO public.answers (id, question_id, answer_text, is_correct, sort_order)
VALUES ('${answer_id}', '${question_id}', '${safe_opt}', ${is_correct}, 0);
`);
    }
}

fs.writeFileSync('logo_pack.sql', Object.values(sql_statements).join('\n'));
console.log("Created logo_pack.sql");
