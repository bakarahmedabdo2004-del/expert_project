import 'package:flutter/material.dart';
import 'filter_bottom_sheet.dart'; 

class SearchAndFilterBar extends StatelessWidget {
  const SearchAndFilterBar({super.key});


  void _showFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, 
      builder: (BuildContext context) {
    
        return const FilterBottomSheet(); 
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        textDirection: TextDirection.rtl,
        children: <Widget>[
          // ------------------------------------------
          
          // ------------------------------------------

          GestureDetector( 
            onTap: () => _showFilterSheet(context),
            child: Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: const Color(0xFF00B9D5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.filter_list,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),
          const SizedBox(width: 10),
          
          // ------------------------------------------
          
          // ------------------------------------------
          Expanded(
            child: Container(
              height: 45,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: const TextField(
                textAlign: TextAlign.right, 
                textDirection: TextDirection.rtl,
                decoration: InputDecoration(
                  hintText: 'دكتور أسنان',
                  hintStyle: TextStyle(color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.only(bottom: 12),
                  suffixIcon: Icon(Icons.search, color: Colors.grey, size: 24),
                  prefixIcon: SizedBox(), 
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}