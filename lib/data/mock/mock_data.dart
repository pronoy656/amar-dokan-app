import '../../models/shop_models.dart';

// Mock data for UI-first development. Replaced by API data later.
const mockProducts = <Product>[
  Product(id: '1', name: 'চাল (মিনিকেট)', price: 72, stock: 48, unit: 'কেজি'),
  Product(id: '2', name: 'সয়াবিন তেল ১ লিটার', price: 185, stock: 4, unit: 'বোতল'),
  Product(id: '3', name: 'চিনি', price: 115, stock: 26, unit: 'কেজি'),
  Product(id: '4', name: 'ডাল (মসুর)', price: 140, stock: 18, unit: 'কেজি'),
  Product(id: '5', name: 'লবণ ১ কেজি', price: 42, stock: 3, unit: 'প্যাকেট'),
  Product(id: '6', name: 'আটা ২ কেজি', price: 130, stock: 31, unit: 'প্যাকেট'),
];

const mockDues = <CustomerDue>[
  CustomerDue(name: 'করিম মিয়া', phone: '01712-345678', due: 850, lastPurchase: 'আজ'),
  CustomerDue(name: 'সালমা বেগম', phone: '01812-998877', due: 420, lastPurchase: 'গতকাল'),
  CustomerDue(name: 'হাসান আলী', phone: '01912-112233', due: 1240, lastPurchase: '২ দিন আগে'),
  CustomerDue(name: 'রফিক উদ্দিন', phone: '01612-445566', due: 310, lastPurchase: '৩ দিন আগে'),
];

const mockWeeklySales = <double>[8200, 9400, 7600, 11200, 9800, 12450, 10600];
