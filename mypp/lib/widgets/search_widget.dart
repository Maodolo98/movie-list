import 'package:flutter/material.dart';

class SearchWidget extends StatefulWidget {
  final String hintText;
  final ValueChanged<String> onChanged;
  final TextEditingController? controller;
  final bool autofocus;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? cursorColor;
  final Color? hintColor;
  final Color? iconColor;

  const SearchWidget({
    Key? key,
    this.hintText = 'Rechercher...',
    required this.onChanged,
    this.controller,
    this.autofocus = false,
    this.backgroundColor,
    this.textColor,
    this.cursorColor,
    this.hintColor,
    this.iconColor,
  }) : super(key: key);

  @override
  _SearchWidgetState createState() => _SearchWidgetState();
}

class _SearchWidgetState extends State<SearchWidget> {
  late TextEditingController _controller;
  bool _showClearButton = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {
      _showClearButton = _controller.text.isNotEmpty;
    });
    widget.onChanged(_controller.text);
  }

  void _clearSearch() {
    _controller.clear();
    widget.onChanged('');
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    
    return AnimatedContainer(
      duration: Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: widget.backgroundColor ?? theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: _controller,
        autofocus: widget.autofocus,
        style: TextStyle(
          color: widget.textColor ?? theme.textTheme.bodyMedium?.color,
          fontSize: 16,
        ),
        cursorColor: widget.cursorColor ?? theme.primaryColor,
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: TextStyle(
            color: widget.hintColor ?? theme.hintColor,
            fontSize: 16,
          ),
          prefixIcon: Icon(
            Icons.search,
            color: widget.iconColor ?? theme.iconTheme.color?.withOpacity(0.6),
          ),
          suffixIcon: _showClearButton
              ? IconButton(
                  icon: Icon(
                    Icons.clear,
                    color: widget.iconColor ?? theme.iconTheme.color?.withOpacity(0.6),
                  ),
                  onPressed: _clearSearch,
                )
              : null,
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        ),
        textInputAction: TextInputAction.search,
        onSubmitted: widget.onChanged,
        onChanged: (value) {
          setState(() {
            _showClearButton = value.isNotEmpty;
          });
          widget.onChanged(value);
        },
      ),
    );
  }
}