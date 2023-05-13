import 'package:flutter/material.dart';

class CurrenceySearch extends StatefulWidget {
  final String text;
  final String hintText;
  final ValueChanged<String> onTextChanged;

  const CurrenceySearch({
    super.key,
    required this.text,
    this.hintText = 'Search',
    required this.onTextChanged,
  });

  @override
  State<CurrenceySearch> createState() => _CurrenceySearchState();
}

class _CurrenceySearchState extends State<CurrenceySearch> {
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(4.0, 10.0, 4.0, 0.0),
      child: TextField(
        controller: controller,
        onChanged: widget.onTextChanged,
        decoration: InputDecoration(
            icon: Icon(
              Icons.search,
              color: Colors.grey.shade700,
            ),
            suffixIcon: widget.text.isNotEmpty
                ? GestureDetector(
                    child: Icon(
                      Icons.close,
                      color: Colors.grey.shade700,
                    ),
                    onTap: () {
                      controller.clear();
                      widget.onTextChanged('');
                      FocusScope.of(context).requestFocus(FocusNode());
                    },
                  )
                : null,
            border: InputBorder.none,
            hintText: widget.hintText,
            hintStyle: TextStyle(fontSize: 18, color: Colors.grey.shade500)),
      ),
    );
  }
}
