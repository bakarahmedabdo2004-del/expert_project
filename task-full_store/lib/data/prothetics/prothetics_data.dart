import 'package:get/get.dart';
import '../../models/prothetics/product_models.dart';
const List<ProductItem> allProducts = [
  // Prosthetics / Lower Limb 
  ProductItem(
    name: 'Carbon Fibre Prosthetic Foot',
    description:
        'High-performance energy-return carbon blade for active and athletic users.',
    imageUrl:
        'https://images.unsplash.com/photo-1607619056574-7b8d3ee536b2?w=800&q=80',
    requiresConsultation: true,
    price: 14500,
    hasBookButton: true,
    category: ProductCategory.prosthetics,
    subCategory: ProstheticSubCategory.lowerLimb,
    tag: 'BESTSELLER',
  ),
  ProductItem(
    name: 'Microprocessor Knee Joint',
    description:
        'Intelligent hydraulic knee with real-time gait adaptation and stumble recovery.',
    imageUrl:
        'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=800&q=80',
    requiresConsultation: true,
    price: 62000,
    hasBookButton: true,
    category: ProductCategory.prosthetics,
    subCategory: ProstheticSubCategory.lowerLimb,
    tag: 'PREMIUM',
  ),
  ProductItem(
    name: 'Transtibial SACH Foot',
    description:
        'Solid ankle cushion heel prosthetic for everyday low-impact ambulation.',
    imageUrl:
        'https://images.unsplash.com/photo-1559757175-5700dde675bc?w=800&q=80',
    requiresConsultation: true,
    price: 5800,
    hasBookButton: true,
    category: ProductCategory.prosthetics,
    subCategory: ProstheticSubCategory.lowerLimb,
  ),
  // Prosthetics / Upper Limb 
  ProductItem(
    name: 'Body-Powered Hook Terminal',
    description:
        'Durable stainless-steel voluntary-opening hook for strong functional grip.',
    imageUrl:
        'https://images.unsplash.com/photo-1581093806997-124204d9fa9d?w=800&q=80',
    requiresConsultation: true,
    price: 8900,
    hasBookButton: true,
    category: ProductCategory.prosthetics,
    subCategory: ProstheticSubCategory.upperLimb,
    tag: 'NEW',
  ),
  ProductItem(
    name: 'Myoelectric Prosthetic Hand',
    description:
        'EMG-controlled multi-grip electric hand with glove and wrist rotation.',
    imageUrl:
        'https://images.unsplash.com/photo-1485827404703-89b55fcc595e?w=800&q=80',
    requiresConsultation: true,
    price: 78000,
    hasBookButton: true,
    category: ProductCategory.prosthetics,
    subCategory: ProstheticSubCategory.upperLimb,
    tag: 'PREMIUM',
  ),
  ProductItem(
    name: 'Partial Hand Prosthesis',
    description:
        'Custom silicone partial restoration for finger and metacarpal amputees.',
    imageUrl:
        'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?w=800&q=80',
    requiresConsultation: true,
    price: 11200,
    hasBookButton: true,
    category: ProductCategory.prosthetics,
    subCategory: ProstheticSubCategory.upperLimb,
  ),
  // Prosthetics / Pediatric
  ProductItem(
    name: 'Pediatric Activity Foot',
    description:
        'Lightweight dynamic foot designed for growing children aged 3-12, adjustable pylon.',
    imageUrl:
        'https://images.unsplash.com/photo-1503454537195-1dcabb73ffb9?w=800&q=80',
    requiresConsultation: true,
    price: 9600,
    hasBookButton: true,
    category: ProductCategory.prosthetics,
    subCategory: ProstheticSubCategory.pediatric,
    tag: 'NEW',
  ),
  ProductItem(
    name: 'Pediatric Above-Knee Socket',
    description:
        'Thermoplastic transfemoral socket for children with adjustable growth interface.',
    imageUrl:
        'https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=800&q=80',
    requiresConsultation: true,
    price: 13400,
    hasBookButton: true,
    category: ProductCategory.prosthetics,
    subCategory: ProstheticSubCategory.pediatric,
  ),
  // Orthotics
  ProductItem(
    name: 'Knee Brace Support',
    description:
        'Dynamic hinged brace for post-operative rehabilitation and ligament recovery.',
    imageUrl:
        'https://images.unsplash.com/photo-1598300042247-d088f8ab3a91?w=800&q=80',
    category: ProductCategory.orthotics,
  ),
  ProductItem(
    name: 'Spinal Orthosis Brace',
    description:
        'Custom thermoplastic support designed for severe spinal correction.',
    imageUrl:
        'https://images.unsplash.com/photo-1559757148-5c350d0d3c56?w=800&q=80',
    requiresConsultation: true,
    price: 8200,
    hasBookButton: true,
    category: ProductCategory.orthotics,
  ),
  // Walking Aids
  ProductItem(
    name: 'Adjustable Walking Frame',
    description:
        'Lightweight aluminium folding walker with height adjustment for mobility support.',
    imageUrl:
        'https://images.unsplash.com/photo-1631815587646-b85a1bb027e1?w=800&q=80',
    category: ProductCategory.walkingAids,
  ),
];

List<String> filterLabels = [
  'all_products'.tr,
  'prosthetics'.tr,
  'orthotics'.tr,
  'walking_aids'.tr,
];

List<String> subCategoryLabels = [
  'all_products'.tr,
  'lower_limb'.tr,
  'upper_limb'.tr,
  'pediatric'.tr,
];