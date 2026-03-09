// import 'package:flutter/material.dart';

// class VerificationCodeField extends StatefulWidget {
//   final int length;
//   final void Function(String) onCompleted;
//   final void Function(String)? onChanged;

//   const VerificationCodeField({
//     super.key,
//     this.length = 6,
//     required this.onCompleted,
//     this.onChanged,
//   });

//   @override
//   State<VerificationCodeField> createState() => _VerificationCodeFieldState();
// }

// class _VerificationCodeFieldState extends State<VerificationCodeField> {
//   late List<TextEditingController> _controllers;
//   late List<FocusNode> _focusNodes;

//   @override
//   void initState() {
//     super.initState();
//     _controllers = List.generate(widget.length, (_) => TextEditingController());
//     _focusNodes = List.generate(widget.length, (_) => FocusNode());

//     // Rebuild when value changes so border updates
//     for (final c in _controllers) {
//       c.addListener(() => setState(() {}));
//     }
//   }

//   @override
//   void dispose() {
//     for (final c in _controllers) {
//       c.dispose();
//     }
//     for (final f in _focusNodes) {
//       f.dispose();
//     }
//     super.dispose();
//   }

//   void _onChanged(int index, String value) {
//     if (value.length == 1) {
//       if (index < widget.length - 1) {
//         _focusNodes[index + 1].requestFocus();
//       } else {
//         _focusNodes[index].unfocus();
//       }
//     }

//     if (value.isEmpty && index > 0) {
//       _focusNodes[index - 1].requestFocus();
//     }

//     // Check if all fields are filled
//     final code = _controllers.map((c) => c.text).join();

//     if (code.length == widget.length) {
//       widget.onCompleted(code);
//     } else {
//       widget.onChanged?.call(code);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children: List.generate(widget.length, (index) {
//         final hasValue = _controllers[index].text.isNotEmpty;

//         return Container(
//           width: 45,
//           margin: const EdgeInsets.symmetric(horizontal: 5),
//           child: TextField(
//             controller: _controllers[index],
//             focusNode: _focusNodes[index],
//             textAlign: TextAlign.center,
//             keyboardType: TextInputType.number,
//             maxLength: 1,

//             style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
//             decoration: InputDecoration(
//               contentPadding: EdgeInsets.symmetric(vertical: 4),
//               counterText: '',
//               filled: true,
//               fillColor: Color.fromARGB(148, 226, 241, 255),

//               enabledBorder: UnderlineInputBorder(
//                 borderSide: BorderSide(
//                   width: hasValue ? 2 : 2,
//                   color: hasValue
//                       ? Theme.of(context).colorScheme.secondary
//                       : const Color.fromARGB(179, 95, 147, 196),
//                 ),
//               ),
//               focusedBorder: const UnderlineInputBorder(
//                 borderSide: BorderSide(
//                   width: 2,
//                   color: Color.fromARGB(
//                     255,
//                     63,
//                     127,
//                     187,
//                   ), // keep focused border untouched
//                 ),
//               ),
//             ),

//             onChanged: (value) => _onChanged(index, value),
//           ),
//         );
//       }),
//     );
//   }
// }
