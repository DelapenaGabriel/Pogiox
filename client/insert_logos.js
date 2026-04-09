import { createClient } from '@supabase/supabase-js';

const SUPABASE_URL = 'https://zxhchqsgblydaiajftif.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inp4aGNocXNnYmx5ZGFpYWpmdGlmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzUyNTA5OTYsImV4cCI6MjA5MDgyNjk5Nn0.gyZrqzdwGYaC2HA2wV6C0mmHu7PPPqOgbBfxKrR-JP8';

const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY);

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

async function insertData() {
    console.log("Creating Pack...");
    const { data: pack, error: packErr } = await supabase.from('quiz_packs').insert({
        title: 'Guess the Logo',
        description: 'Identify the famous brand from its logo alone! No words allowed!',
        category: 'Pop Culture',
        image_url: 'https://logo.clearbit.com/apple.com?size=400',
        question_count: brands.length
    }).select().single();

    if (packErr) {
        console.error("Failed to insert pack:", packErr.message);
        return;
    }
    const pack_id = pack.id;
    console.log("Pack created with ID:", pack_id);

    let progress = 0;
    for (const [brand_name, domain] of brands) {
        const img_url = `https://logo.clearbit.com/${domain}?size=400`;
        
        const { data: q, error: qErr } = await supabase.from('questions').insert({
            quiz_pack_id: pack_id,
            question_text: 'Which brand does this logo belong to?',
            question_type: 'multiple_choice',
            image_url: img_url,
            time_limit: 15,
            points: 1000,
            category: 'Logos'
        }).select().single();
        
        if (qErr) {
            console.error("Failed to insert question:", qErr.message);
            continue;
        }

        const question_id = q.id;

        // Answers
        let options = [brand_name];
        while (options.length < 4) {
            let wrong = brands[Math.floor(Math.random() * brands.length)][0];
            if (!options.includes(wrong)) {
                options.push(wrong);
            }
        }
        
        options.sort(() => Math.random() - 0.5);
        
        const answerPayloads = options.map(opt => ({
            question_id: question_id,
            answer_text: opt,
            is_correct: opt === brand_name
        }));

        await supabase.from('answers').insert(answerPayloads);
        progress++;
        if (progress % 10 === 0) {
            console.log(`Inserted ${progress}/${brands.length} questions`);
        }
    }
    console.log("Done inserting all logos!");
}

insertData();
