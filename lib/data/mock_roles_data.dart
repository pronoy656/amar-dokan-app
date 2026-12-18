// Mock data for role screens (owner extras, admin, customer portal).
// Replaced by API data later; shapes mirror the web app.

class ExpenseItem {
  const ExpenseItem(this.title, this.category, this.amount, this.when);
  final String title;
  final String category;
  final double amount;
  final String when;
}

const mockExpenses = <ExpenseItem>[
  ExpenseItem('দোকান ভাড়া', 'ভাড়া', 12000, '১ ডিসেম্বর'),
  ExpenseItem('বিদ্যুৎ বিল', 'ইউটিলিটি', 1840, 'গতকাল'),
  ExpenseItem('পণ্য পরিবহন', 'পরিবহন', 650, 'আজ'),
  ExpenseItem('চা-নাস্তা', 'অন্যান্য', 240, 'আজ'),
];

class StaffMember {
  const StaffMember(this.name, this.phone, this.since, this.active);
  final String name;
  final String phone;
  final String since;
  final bool active;
}

const mockStaff = <StaffMember>[
  StaffMember('সাকিব হাসান', '01712-778899', 'জুলাই ২০২৫', true),
  StaffMember('নাঈম ইসলাম', '01812-334455', 'সেপ্টেম্বর ২০২৫', true),
];

class InvoiceItem {
  const InvoiceItem(this.no, this.customer, this.amount, this.status);
  final String no;
  final String customer;
  final double amount;
  final String status; // পরিশোধিত / বাকি / আংশিক
}

const mockInvoices = <InvoiceItem>[
  InvoiceItem('INV-1042', 'করিম মিয়া', 850, 'বাকি'),
  InvoiceItem('INV-1041', 'নগদ বিক্রি', 1240, 'পরিশোধিত'),
  InvoiceItem('INV-1040', 'সালমা বেগম', 620, 'আংশিক'),
  InvoiceItem('INV-1039', 'হাসান আলী', 1240, 'বাকি'),
];

/// Customer portal: dues grouped by shop, like the web portal.
class ShopDue {
  const ShopDue(this.shop, this.area, this.due, this.lastBuy, this.items);
  final String shop;
  final String area;
  final double due;
  final String lastBuy;
  final List<String> items;
}

const mockMyDues = <ShopDue>[
  ShopDue('রহিম স্টোর', 'মিরপুর ১০', 850, 'আজ', ['চাল ৫ কেজি — ৳৩৬০', 'তেল ১ লিটার — ৳১৮৫', 'চিনি ২ কেজি — ৳২৩০', 'লবণ — ৳৭৫']),
  ShopDue('জনতা জেনারেল স্টোর', 'মিরপুর ১১', 420, '৩ দিন আগে', ['ডাল ১ কেজি — ৳১৪০', 'আটা ২ কেজি — ৳১৩০', 'ডিম ১ ডজন — ৳১৫০']),
];

class AdminShop {
  const AdminShop(this.name, this.owner, this.area, this.plan, this.sales);
  final String name;
  final String owner;
  final String area;
  final String plan; // Pro / Free
  final double sales;
}

const mockAdminShops = <AdminShop>[
  AdminShop('রহিম স্টোর', 'রহিম উদ্দিন', 'মিরপুর, ঢাকা', 'Pro', 184500),
  AdminShop('জনতা জেনারেল স্টোর', 'আব্দুল করিম', 'উত্তরা, ঢাকা', 'Free', 96200),
  AdminShop('মা-বাবার দোয়া স্টোর', 'শাহিন আলম', 'চট্টগ্রাম', 'Pro', 141800),
  AdminShop('নিউ সিটি বাজার', 'ফারুক হোসেন', 'খুলনা', 'Free', 58700),
];

class AdminPayment {
  const AdminPayment(this.shop, this.amount, this.method, this.when);
  final String shop;
  final double amount;
  final String method;
  final String when;
}

const mockAdminPayments = <AdminPayment>[
  AdminPayment('রহিম স্টোর', 499, 'বিকাশ', 'আজ'),
  AdminPayment('মা-বাবার দোয়া স্টোর', 499, 'নগদ', 'গতকাল'),
  AdminPayment('রহিম স্টোর', 850, 'বাকি পরিশোধ', '২ দিন আগে'),
];
