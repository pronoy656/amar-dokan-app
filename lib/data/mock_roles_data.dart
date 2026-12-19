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
  const ShopDue(this.shop, this.area, this.stall, this.due, this.lastBuy, this.items);
  final String shop;
  final String area;
  final String stall;
  final double due;
  final String lastBuy;
  final List<String> items;
}

const mockMyDues = <ShopDue>[
  ShopDue('রহিম স্টোর', 'মিরপুর ১০', 'দোকান নং ১২, মিরপুর বাজার', 850, 'আজ', ['চাল ৫ কেজি — ৳৩৬০', 'তেল ১ লিটার — ৳১৮৫', 'চিনি ২ কেজি — ৳২৩০', 'লবণ — ৳৭৫']),
  ShopDue('জনতা জেনারেল স্টোর', 'মিরপুর ১১', 'দোকান নং ৪, জনতা মার্কেট', 420, '৩ দিন আগে', ['ডাল ১ কেজি — ৳১৪০', 'আটা ২ কেজি — ৳১৩০', 'ডিম ১ ডজন — ৳১৫০']),
  ShopDue('মা-বাবার দোয়া স্টোর', 'মিরপুর ১০', 'দোকান নং ৭, সেনপাড়া বাজার', 640, 'গতকাল', ['সয়াবিন তেল ২ লিটার — ৳৩৭০', 'চিনি ১ কেজি — ৳১১৫', 'চা পাতা — ৳১৫৫']),
  ShopDue('নিউ সিটি বাজার', 'কাজীপাড়া', 'দোকান নং ২১, সিটি মার্কেট', 285, '৫ দিন আগে', ['আলু ৩ কেজি — ৳১৩৫', 'পেঁয়াজ ১ কেজি — ৳৯০', 'রসুন — ৳৬০']),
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

/// Customer home: who is signed in (demo).
class CustomerProfile {
  const CustomerProfile(this.name, this.email, this.phone, this.area);
  final String name;
  final String email;
  final String phone;
  final String area;
}

const mockCustomer = CustomerProfile(
    'করিম মিয়া', 'karim@email.com', '01712-345678', 'মিরপুর ১০, ঢাকা');

/// A payment the customer made, with its generated invoice.
class PaymentRecord {
  const PaymentRecord(
      this.invoiceNo, this.shop, this.amount, this.method, this.when, this.status);
  final String invoiceNo;
  final String shop;
  final double amount;
  final String method;
  final String when;
  final String status; // পরিশোধিত / প্রক্রিয়াধীন
}

const mockPaymentHistory = <PaymentRecord>[
  PaymentRecord('PAY-2081', 'রহিম স্টোর', 500, 'বিকাশ', '২ দিন আগে', 'পরিশোধিত'),
  PaymentRecord('PAY-2074', 'জনতা জেনারেল স্টোর', 300, 'নগদ', 'গত সপ্তাহে', 'পরিশোধিত'),
  PaymentRecord('PAY-2060', 'রহিম স্টোর', 650, 'রকেট', '২ সপ্তাহ আগে', 'পরিশোধিত'),
];

class CustomerNotification {
  const CustomerNotification(this.title, this.body, this.when, this.unread, this.kind);
  final String title;
  final String body;
  final String when;
  final bool unread;
  final String kind; // বাকি / পরিশোধ / অফার
}

const mockCustomerNotifications = <CustomerNotification>[
  CustomerNotification('রহিম স্টোরে নতুন বাকি যোগ হয়েছে',
      'চাল ৫ কেজিসহ মোট ৳৮৫০ বাকি হয়েছে।', 'আজ', true, 'বাকি'),
  CustomerNotification('পরিশোধ সফল হয়েছে',
      'রহিম স্টোরে বিকাশে ৳৫০০ পরিশোধ হয়েছে। ইনভয়েস PAY-2081', '২ দিন আগে', true, 'পরিশোধ'),
  CustomerNotification('বাকি মনে করিয়ে দেওয়া',
      'জনতা জেনারেল স্টোরে ৳৪২০ বাকি আছে।', '৩ দিন আগে', false, 'বাকি'),
];
