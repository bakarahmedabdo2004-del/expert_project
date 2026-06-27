import '../../models/creams_&_perfumes/perfume_model.dart';

const List<PerfumeModel> perfumes = [
  PerfumeModel(
    brand: 'Floral Essence',
    name: 'Floral Bloom Perfume',
    imageUrl: 'packages/app_links_edited/assets/images/perfumes/perfume1.jpeg',
    price: 1500.00,
    rating: 4.8,
    tags: ['Best Seller', 'Floral', 'Long Lasting'],
    specifications: [
      {'label': 'Type', 'value': 'Eau de Parfum'},
      {'label': 'Size', 'value': '100 ml'},
      {'label': 'Scent Style', 'value': 'Floral'},
      {'label': 'Longevity', 'value': '8-10 hours'},
    ],
    safetyNotes: [
      'For external use only.',
      'Avoid direct contact with eyes.',
      'Store in a cool, dry place away from sunlight.',
    ],
    suitabilityNote:
        'Suitable for daily wear, office use, and soft evening outings.',
  ),
  PerfumeModel(
    brand: 'Velvet Collection',
    name: 'Velvet Rose Body Mist',
    imageUrl: 'packages/app_links_edited/assets/images/perfumes/perfume2.jpeg',
    price: 850.00,
    rating: 4.5,
    tags: ['Fresh', 'Body Mist', 'Everyday Use'],
    specifications: [
      {'label': 'Type', 'value': 'Body Mist'},
      {'label': 'Size', 'value': '250 ml'},
      {'label': 'Scent Style', 'value': 'Rose / Fresh'},
      {'label': 'Longevity', 'value': '4-6 hours'},
    ],
    safetyNotes: [
      'For external use only.',
      'Keep away from heat and flame.',
      'Avoid spraying on irritated skin.',
    ],
    suitabilityNote:
        'Great for quick refreshment during the day and after workouts.',
  ),
  PerfumeModel(
    brand: 'Grace Paris',
    name: 'Grace Perfume Gift Set',
    imageUrl: 'packages/app_links_edited/assets/images/perfumes/perfume3.jpeg',
    price: 3200.00,
    rating: 4.9,
    tags: ['Gift Set', 'Premium', 'Luxury'],
    specifications: [
      {'label': 'Type', 'value': 'Gift Set'},
      {'label': 'Pieces', 'value': '3 Items'},
      {'label': 'Scent Style', 'value': 'Elegant / Luxury'},
      {'label': 'Occasion', 'value': 'Special Events'},
    ],
    safetyNotes: [
      'For external use only.',
      'Do not expose to direct sunlight for long periods.',
      'Keep out of reach of children.',
    ],
    suitabilityNote:
        'Perfect as a premium gift and ideal for special occasions.',
  ),
];
