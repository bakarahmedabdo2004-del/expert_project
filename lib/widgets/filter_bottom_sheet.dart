import 'package:flutter/material.dart';


class FilterSelectionButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const FilterSelectionButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF00B9D5) : Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isSelected ? const Color(0xFF00B9D5) : Colors.transparent,
            ),
          ),
          child: Text(
            label,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}


class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  
  String selectedClassification = 'اخصائي';
  String selectedTime = '10:30PM';

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: const EdgeInsets.all(20.0),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            
            const Text(
              'التصنيف',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 10),

          
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FilterSelectionButton(
                  label: 'صيدلي',
                  isSelected: selectedClassification == 'صيدلي',
                  onTap: () => setState(() => selectedClassification = 'صيدلي'),
                ),
                FilterSelectionButton(
                  label: 'اخصائي',
                  isSelected: selectedClassification == 'اخصائي',
                  onTap: () => setState(() => selectedClassification = 'اخصائي'),
                ),
                FilterSelectionButton(
                  label: 'جراح',
                  isSelected: selectedClassification == 'جراح',
                  onTap: () => setState(() => selectedClassification = 'جراح'),
                ),
              ],
            ),

            const SizedBox(height: 20),

         
            const Text(
              'الوقت',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 10),

         
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                FilterSelectionButton(
                  label: '11:00PM',
                  isSelected: selectedTime == '11:00PM',
                  onTap: () => setState(() => selectedTime = '11:00PM'),
                ),
                FilterSelectionButton(
                  label: '10:30PM',
                  isSelected: selectedTime == '10:30PM',
                  onTap: () => setState(() => selectedTime = '10:30PM'),
                ),
                FilterSelectionButton(
                  label: '10:00PM',
                  isSelected: selectedTime == '10:00PM',
                  onTap: () => setState(() => selectedTime = '10:00PM'),
                ),
              ],
            ),

            const SizedBox(height: 25),

         
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                    
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00B9D5),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'تنفيذ',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                      textDirection: TextDirection.rtl,
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                TextButton(
                  onPressed: () {
                  
                    setState(() {
                      selectedClassification = '';
                      selectedTime = '';
                    });
                  },
                  child: const Text(
                    'مسح الترتيب',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                    textDirection: TextDirection.rtl,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}