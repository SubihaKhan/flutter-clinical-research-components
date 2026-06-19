import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:intl/intl.dart';
import 'package:motion_tab_bar/MotionTabBar.dart';
import 'package:flutter/foundation.dart';

// for medicine conainer

class MedicineInfo {
  String? name;
  String? route; // IV, IM, Oral
  String? dosage;

  MedicineInfo({
    this.name,
    this.route,
    this.dosage,
  });
}

class MedicineBox extends StatefulWidget {
  final MedicineInfo medicine;
  final Function()? onRemove;

  const MedicineBox({
    super.key,
    required this.medicine,
    this.onRemove,
  });

  @override
  State<MedicineBox> createState() => _MedicineBoxState();
}

class _MedicineBoxState extends State<MedicineBox> {
  final List<String> routes = ["IV", "IM", "Oral"];

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            /// Medicine Name
            Expanded(
              flex: 3,
              child: TextField(
                decoration: const InputDecoration(
                  labelText: "Name",
                ),
                onChanged: (value) => widget.medicine.name = value,
              ),
            ),

            const SizedBox(width: 10),

            /// Route
            Expanded(
              flex: 2,
              child: DropdownButtonFormField(
                value: widget.medicine.route,
                items: routes
                    .map((r) => DropdownMenuItem(
                          value: r,
                          child: Text(r),
                        ))
                    .toList(),
                decoration: const InputDecoration(labelText: "Route"),
                onChanged: (value) {
                  setState(() {
                    widget.medicine.route = value.toString();
                  });
                },
              ),
            ),

            const SizedBox(width: 10),

            /// Dosage
            Expanded(
              flex: 2,
              child: TextField(
                decoration: const InputDecoration(
                  labelText: "Dosage",
                ),
                onChanged: (value) => widget.medicine.dosage = value,
              ),
            ),

            const SizedBox(width: 10),

            /// Delete button
            if (widget.onRemove != null)
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: widget.onRemove,
              ),
          ],
        ),
      ),
    );
  }
}

// Reusable Section Container
class FormSection extends StatelessWidget {
  final String title;
  final Color backgroundColor;
  final Color borderColor;

  const FormSection({
    Key? key,
    required this.title,
    this.backgroundColor = Colors.teal,
    this.borderColor = const Color(0xff009688),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: backgroundColor.withOpacity(0.05),
        border: Border.all(color: borderColor, width: 2.0),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Reusable Question Container
class QuestionContainer extends StatelessWidget {
  final String label;
  final Widget child;
  final double? maxHeight;
  final EdgeInsetsGeometry? padding;

  const QuestionContainer({
    Key? key,
    required this.label,
    required this.child,
    this.maxHeight,
    this.padding,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LimitedBox(
      maxHeight: maxHeight ?? double.infinity,
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
          color: Colors.teal[100],
          border: Border.all(color: const Color(0xff009688), width: 2.0),
          borderRadius: BorderRadius.circular(10.0),
        ),
        child: Row(
          children: [
            Flexible(
              child: Padding(
                padding: padding ??
                    const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: Theme.of(context).textTheme.headline6?.copyWith(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 15),
                    child,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Reusable Text Input Question
class TextQuestion extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? hintText;
  final String? errorText;
  final bool readOnly;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final bool isGrey;
  final VoidCallback? onTap;
  final bool obscureText; // new

  const TextQuestion({
    Key? key,
    required this.label,
    required this.controller,
    this.hintText,
    this.errorText,
    this.readOnly = false,
    this.keyboardType,
    this.inputFormatters,
    this.textCapitalization = TextCapitalization.none,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.isGrey = false,
    this.onTap,
    this.obscureText = false, // new
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return QuestionContainer(
      label: label,
      child: Material(
        elevation: 2.0,
        borderRadius: const BorderRadius.all(Radius.circular(30)),
        child: TextFormField(
          controller: controller,
          readOnly: readOnly,
          validator: validator,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          textCapitalization: textCapitalization,
          onChanged: onChanged,
          cursorColor: Colors.teal,
          decoration: InputDecoration(
            hintText: hintText,
            prefixIcon: isGrey
                ? Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(30),
                        bottomLeft: Radius.circular(30),
                      ),
                    ),
                    child: prefixIcon,
                  )
                : prefixIcon,
            suffixIcon: suffixIcon,
            filled: isGrey,
            fillColor: isGrey ? Colors.grey[300] : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: isGrey ? BorderSide.none : const BorderSide(),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 25, vertical: 13),
            errorText: errorText,
          ),
        ),
      ),
    );
  }
}

// Reusable Radio Button Group

class RadioQuestion extends StatefulWidget {
  final String question;
  final int groupValue;
  final ValueChanged<int?>? onChanged;
  final String errorKey;
  final Map<String, String> radioErrors;
  final List<String> options;
  final bool showDontKnow;
  final bool showNotAvailable;
  final bool showOther;
  final bool readOnly;
  final bool isGrey;
  final TextEditingController? otherSpecifyController;
  final bool validateOtherSpecify; // New property

  const RadioQuestion({
    Key? key,
    required this.question,
    required this.groupValue,
    required this.onChanged,
    required this.errorKey,
    required this.radioErrors,
    this.options = const ["Yes", "No"],
    this.showDontKnow = false,
    this.showNotAvailable = false,
    this.showOther = false,
    this.readOnly = false,
    this.isGrey = false,
    this.otherSpecifyController,
    this.validateOtherSpecify = true, // Default to true
  }) : super(key: key);

  @override
  State<RadioQuestion> createState() => _RadioQuestionState();
}

class _RadioQuestionState extends State<RadioQuestion> {
  late int selectedValue;
  late TextEditingController otherSpecifyController;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.groupValue;
    otherSpecifyController =
        widget.otherSpecifyController ?? TextEditingController();
  }

  @override
  void didUpdateWidget(covariant RadioQuestion oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.groupValue != oldWidget.groupValue) {
      setState(() {
        selectedValue = widget.groupValue;

        if (selectedValue == 0 && otherSpecifyController.text.isNotEmpty) {
          otherSpecifyController.clear();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    List<String> allOptions = [...widget.options];
    if (widget.showDontKnow) allOptions.add("Don't know");
    if (widget.showNotAvailable) allOptions.add("Not available");
    if (widget.showOther) allOptions.add("Other");
    return Container(
      color: widget.isGrey ? Colors.grey[200] : Colors.transparent,
      child: QuestionContainer(
        label: widget.question,
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: allOptions.asMap().entries.map((entry) {
                final text = entry.value;
                final value = _getOptionValue(text);

                return Row(
                  children: [
                    Radio<int>(
                      activeColor: Colors.teal,
                      value: value,
                      groupValue: selectedValue == 0 ? null : selectedValue,
                      onChanged: widget.readOnly
                          ? null
                          : (val) {
                              setState(() {
                                selectedValue = val!;
                                widget.onChanged?.call(val);

                                if (selectedValue != 66 &&
                                    otherSpecifyController.text.isNotEmpty) {
                                  otherSpecifyController.clear();
                                }
                              });
                            },
                      toggleable: false,
                    ),
                    Text(text, style: const TextStyle(fontSize: 18)),
                  ],
                );
              }).toList(),
            ),
            // if (selectedValue == 66) // "Other" selected
            //   Padding(
            //     padding: const EdgeInsets.only(left: 40, top: 5),
            //     child: TextField(
            //       controller: otherSpecifyController,
            //       decoration: const InputDecoration(
            //         hintText: 'Please specify',
            //         border: OutlineInputBorder(),
            //         isDense: true,
            //       ),
            //       // Add validation only if validateOtherSpecify is true
            //       onChanged: widget.validateOtherSpecify
            //           ? (value) {
            //         if (value.trim().isEmpty) {
            //           widget.radioErrors[widget.errorKey] =
            //           'Please specify other option';
            //         } else {
            //           widget.radioErrors.remove(widget.errorKey);
            //         }
            //       }
            //           : null,
            //     ),
            //   ),
            if (selectedValue == 66) // "Other" selected
              Padding(
                padding: const EdgeInsets.only(left: 40, top: 5),
                child: TextFormField(
                  controller: otherSpecifyController,
                  decoration: const InputDecoration(
                    hintText: 'Please specify',
                    border: OutlineInputBorder(),
                    isDense: true,
                  ),
                  validator: (value) {
                    if (widget.validateOtherSpecify) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please specify other option';
                      }
                      // Only allow A-Z, a-z, 0-9
                      final regex = RegExp(r'^[A-Za-z0-9 ]+$');
                      if (!regex.hasMatch(value.trim())) {
                        return 'Only letters and numbers are allowed';
                      }
                    }
                    return null;
                  },
                ),
              ),

            if (widget.radioErrors.containsKey(widget.errorKey))
              Text(
                widget.radioErrors[widget.errorKey]!,
                style: const TextStyle(color: Colors.red, fontSize: 14),
              ),
          ],
        ),
      ),
    );
  }

  int _getOptionValue(String label) {
    switch (label.toLowerCase()) {
      case "don't know":
        return 888;
      case "not available":
        return 999;
      case "other":
      case "others":
        return 66;
      case "yes":
        return 1;
      case "no":
        return 2;
      default:
        return widget.options.indexOf(label) + 1;
    }
  }
}

// class RadioQuestion extends StatefulWidget {
//   final String question;
//   final int groupValue;
//   final ValueChanged<int?>? onChanged;
//   final String errorKey;
//   final Map<String, String> radioErrors;
//   final List<String> options;
//   final bool showDontKnow;
//   final bool showNotAvailable;
//   final bool showOther;
//   final bool readOnly;
//   final bool isGrey;
//   final TextEditingController? otherSpecifyController;
//   final bool validateOtherSpecify; // New property
//
//
//   const RadioQuestion({
//     Key? key,
//     required this.question,
//     required this.groupValue,
//     required this.onChanged,
//     required this.errorKey,
//     required this.radioErrors,
//     this.options = const ["Yes", "No"],
//     this.showDontKnow = false,
//     this.showNotAvailable = false,
//     this.showOther = false,
//     this.readOnly = false,
//     this.isGrey=false,
//     this.otherSpecifyController,
//     this.validateOtherSpecify = true,
//   }) : super(key: key);
//
//   @override
//   State<RadioQuestion> createState() => _RadioQuestionState();
// }
//
// class _RadioQuestionState extends State<RadioQuestion> {
//   late int selectedValue;
//   late TextEditingController otherSpecifyController;
//
//   @override
//   void initState() {
//     super.initState();
//     selectedValue = widget.groupValue;
//     otherSpecifyController =
//         widget.otherSpecifyController ?? TextEditingController();
//   }
//
//   ///  Added: keep local state in sync when parent changes
//   @override
//   void didUpdateWidget(covariant RadioQuestion oldWidget) {
//     super.didUpdateWidget(oldWidget);
//     if (widget.groupValue != oldWidget.groupValue) {
//       setState(() {
//         selectedValue = widget.groupValue;
//
//         ///  Clear "Other specify" text when reset to 0
//         if (selectedValue == 0 && otherSpecifyController.text.isNotEmpty) {
//           otherSpecifyController.clear();
//         }
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     List<String> allOptions = [...widget.options];
//     if (widget.showDontKnow) allOptions.add("Don't know");
//     if (widget.showNotAvailable) allOptions.add("Not available");
//     if (widget.showOther) allOptions.add("Other");
//     return Container(
//       color: widget.isGrey ? Colors.grey[200] : Colors.transparent, //  bg color
//       child: QuestionContainer(
//         label: widget.question,
//         padding: const EdgeInsets.all(10),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: allOptions.asMap().entries.map((entry) {
//                 final text = entry.value;
//                 final value = _getOptionValue(text);
//
//                 return Row(
//                   children: [
//                     Radio<int>(
//                       activeColor: Colors.teal,
//                       value: value,
//                       groupValue:
//                       selectedValue == 0 ? null : selectedValue, //  0 = no selection
//                       onChanged: widget.readOnly
//                           ? null
//                           : (val) {
//                         setState(() {
//                           selectedValue = val!;
//                           widget.onChanged?.call(val);
//
//                           ///  Clear text if switching away from "Other"
//                           if (selectedValue != 66 &&
//                               otherSpecifyController.text.isNotEmpty) {
//                             otherSpecifyController.clear();
//                           }
//                         });
//                       },
//
//                       // groupValue: widget.readOnly && selectedValue == 0
//                       //     ? -1
//                       //     : selectedValue,
//                       // onChanged: widget.readOnly
//                       //     ? null
//                       //     : (val) {
//                       //   setState(() {
//                       //     selectedValue = val!;
//                       //     widget.onChanged?.call(val);
//                       //   });
//                       // },
//                       toggleable: false,
//                     ),
//                     Text(text, style: const TextStyle(fontSize: 18)),
//                   ],
//                 );
//               }).toList(),
//             ),
//             if (selectedValue == 66) // "Other" selected
//               Padding(
//                 padding: const EdgeInsets.only(left: 40, top: 5),
//                 child: TextField(
//                   controller: otherSpecifyController,
//                   decoration: const InputDecoration(
//                     hintText: 'Please specify',
//                     border: OutlineInputBorder(),
//                     isDense: true,
//                   ),
//                 ),
//               ),
//             if (widget.radioErrors.containsKey(widget.errorKey))
//               Text(
//                 widget.radioErrors[widget.errorKey]!,
//                 style: const TextStyle(color: Colors.red, fontSize: 14),
//               ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   int _getOptionValue(String label) {
//     switch (label.toLowerCase()) {
//       case "don't know":
//         return 88;
//       case "not available":
//         return 99;
//       case "other":
//       case "others":
//         return 66;
//       case "yes":
//         return 1;
//       case "no":
//         return 2;
//       default:
//         return widget.options.indexOf(label) + 1;
//     }
//   }
// }

// Reusable Checkbox Group

class CheckboxGroup extends StatefulWidget {
  final String questionTitle;
  final List<String> options;
  final List<int> selectedList;
  final Function(int index, bool selected) onChanged;
  final String errorKey;
  final Map<String, String> checkboxErrors;
  final TextEditingController? otherSpecifyController;
  final bool hasOtherOption;
  final String? otherErrorKey; // new

  const CheckboxGroup({
    Key? key,
    required this.questionTitle,
    required this.options,
    required this.selectedList,
    required this.onChanged,
    required this.errorKey,
    required this.checkboxErrors,
    this.otherSpecifyController,
    this.hasOtherOption = false,
    this.otherErrorKey, // new
  }) : super(key: key);

  @override
  State<CheckboxGroup> createState() => _CheckboxGroupState();
}

class _CheckboxGroupState extends State<CheckboxGroup> {
  bool showOtherTextField = false;

  @override
  void initState() {
    super.initState();
    if (widget.hasOtherOption) {
      final otherIndex = widget.options.indexOf('Others.');
      showOtherTextField =
          otherIndex != -1 && widget.selectedList[otherIndex] == 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    return QuestionContainer(
      label: widget.questionTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...widget.options.asMap().entries.map((entry) {
            int index = entry.key;
            String label = entry.value;

            return Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        activeColor: Colors.teal,
                        value: widget.selectedList[index] == 1,
                        onChanged: (bool? val) {
                          final isSelected = val ?? false;

                          /// -------------------------------
                          ///  Handle “Others.”
                          /// -------------------------------
                          if (label == 'Others.') {
                            if (!isSelected &&
                                widget.otherSpecifyController != null) {
                              widget.otherSpecifyController!.clear();
                            }

                            setState(() {
                              showOtherTextField = isSelected;
                            });
                          }

                          /// -------------------------------
                          ///  Handle “None of the above.”
                          /// -------------------------------
                          if (label == "None of the above.") {
                            if (isSelected &&
                                widget.otherSpecifyController != null) {
                              widget.otherSpecifyController!.clear();
                              setState(() {
                                showOtherTextField = false;
                              });
                            }
                          }

                          /// -------------------------------
                          ///  Remove "Other" validation when hidden
                          /// -------------------------------
                          // if (!showOtherTextField &&
                          //     widget.checkboxErrors
                          //         .containsKey("chk_s2_q8_other")) {
                          //   widget.checkboxErrors.remove("chk_s2_q8_other");
                          // }
                          if (!showOtherTextField &&
                              widget.otherErrorKey != null &&
                              widget.checkboxErrors.containsKey(widget.otherErrorKey!)) {
                            widget.checkboxErrors.remove(widget.otherErrorKey!);
                          }

                          /// Notify parent
                          widget.onChanged(index, isSelected);

                          /// -------------------------------
                          ///  Clear checkbox group error
                          /// -------------------------------
                          if (widget.selectedList.contains(1)) {
                            setState(() {
                              widget.checkboxErrors
                                  .remove(widget.errorKey);
                            });
                          }
                        },
                      ),
                      Expanded(
                        child: Text(
                          label,
                          style: const TextStyle(fontSize: 18),
                        ),
                      ),
                    ],
                  ),

                  /// -------------------------------
                  ///  Show "Others specify" field
                  /// -------------------------------
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: (label == 'Others.' &&
                        showOtherTextField &&
                        widget.otherSpecifyController != null)
                        ? Padding(
                      key: const ValueKey('otherField'),
                      padding: const EdgeInsets.only(
                          left: 40.0, top: 8, bottom: 8),
                      child: TextFormField(
                        controller: widget.otherSpecifyController,
                        decoration: const InputDecoration(
                          hintText: 'If others, please specify',
                          border: OutlineInputBorder(),
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                        ),
                        validator: (value) {
                          if (showOtherTextField && (value == null || value.isEmpty)) {
                            return 'Please specify other option';
                          }
                          final alphanumericRegex = RegExp(r'^[a-zA-Z0-9]+$');
                          if (!alphanumericRegex.hasMatch(value!)) {
                            return 'Only letters and numbers are allowed';
                          }
                          return null;
                        },
                      ),
                    )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            );
          }).toList(),

          /// -------------------------------
          ///  Show Checkbox Group Error
          /// -------------------------------
          if (widget.checkboxErrors[widget.errorKey] != null)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text(
                widget.checkboxErrors[widget.errorKey]!,
                style: const TextStyle(color: Colors.red, fontSize: 16),
              ),
            ),
        ],
      ),
    );
  }
}

//   @override
//   Widget build(BuildContext context) {
//     return QuestionContainer(
//       label: widget.questionTitle,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           ...widget.options.asMap().entries.map((entry) {
//             int index = entry.key;
//             String label = entry.value;
//
//             return Padding(
//               padding:
//               const EdgeInsets.symmetric(horizontal: 10.0, vertical: 5),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Checkbox(
//                         activeColor: Colors.teal,
//                         value: widget.selectedList[index] == 1,
//                         onChanged: (bool? val) {
//                           final isSelected = val ?? false;
//                           /// -------------------------------
//                           /// Handle “Others.”
//                           /// -------------------------------
//
//                           if (label == 'Others.') {
//                             // Clear text and hide when unchecked
//                             if (!isSelected &&
//                                 widget.otherSpecifyController != null) {
//                               widget.otherSpecifyController!.clear();
//                             }
//                             setState(() {
//                               showOtherTextField = isSelected;
//                             });
//                           } else {
//                             setState(() {}); // Refresh for other options
//                           }
//
//                           // Notify parent
//                           widget.onChanged(index, isSelected);
//
//                           // Clear error if something selected
//                           if (widget.selectedList.contains(1)) {
//                             setState(() {
//                               widget.checkboxErrors.remove(widget.errorKey);
//                             });
//                           }
//                         },
//                       ),
//                       Expanded(
//                         child: Text(
//                           label,
//                           style: const TextStyle(fontSize: 18),
//                         ),
//                       ),
//                     ],
//                   ),
//
//                   /// 🔹 Animated appearance of "Others specify" text field
//                   AnimatedSwitcher(
//                     duration: const Duration(milliseconds: 300),
//                     child: (label == 'Others.' &&
//                         showOtherTextField &&
//                         widget.otherSpecifyController != null)
//                         ? Padding(
//                       key: const ValueKey('otherField'),
//                       padding: const EdgeInsets.only(
//                           left: 40.0, top: 8, bottom: 8),
//                       child: TextFormField(
//                         controller: widget.otherSpecifyController,
//                         decoration: const InputDecoration(
//                           hintText: 'If others, please specify',
//                           border: OutlineInputBorder(),
//                           contentPadding: EdgeInsets.symmetric(
//                               horizontal: 12, vertical: 8),
//                         ),
//                         validator: (value) {
//                           if (showOtherTextField &&
//                               (value == null || value.isEmpty)) {
//                             return 'Please specify other option';
//                           }
//                           return null;
//                         },
//                       ),
//                     )
//                         : const SizedBox.shrink(),
//                   ),
//                 ],
//               ),
//             );
//           }).toList(),
//
//           if (widget.checkboxErrors[widget.errorKey] != null)
//             Padding(
//               padding: const EdgeInsets.only(top: 8.0),
//               child: Text(
//                 widget.checkboxErrors[widget.errorKey]!,
//                 style: const TextStyle(color: Colors.red, fontSize: 16),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }

// Reuseable Reading data
class ReadingFieldData {
  final String label;
  final String fieldKey;
  final TextEditingController controller;
  final String hintText;
  final String suffixText;
  final Function(String)? onChanged;
  final String? Function(String? value)? validator; // NEW
  final MaskTextInputFormatter? formatter;
  final bool obscure;

  ReadingFieldData({
    required this.label,
    required this.fieldKey,
    required this.controller,
    required this.hintText,
    required this.suffixText,
    this.onChanged,
    this.validator, // NEW
    this.formatter,
    this.obscure = false,
  });
}

class MultiReadingInputSection extends StatefulWidget {
  final String title;
  final List<ReadingFieldData> readings;
  final Function()? onSectionChanged;
  final bool isGrey;
  final bool showDontKnow;
  final int resetDontKnowId; //  Control visibility

  const MultiReadingInputSection({
    Key? key,
    required this.title,
    required this.readings,
    this.onSectionChanged,
    this.isGrey = false,
    this.showDontKnow = false, //  default enabled
    this.resetDontKnowId = 0,
  }) : super(key: key);

  @override
  State<MultiReadingInputSection> createState() =>
      _MultiReadingInputSectionState();
}

// class _MultiReadingInputSectionState extends State<MultiReadingInputSection> {
//   bool dontKnowSelected = false;
//
//   @override
//   void didUpdateWidget(covariant MultiReadingInputSection oldWidget) {
//     super.didUpdateWidget(oldWidget);
//
//     // ✅ Reset if parent hides DK option
//     if (!widget.showDontKnow && dontKnowSelected) {
//       setState(() => dontKnowSelected = false);
//       for (var r in widget.readings) {
//         r.controller.clear();
//       }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: widget.isGrey ? Colors.grey[200] : Colors.transparent,
//       child: QuestionContainer(
//         label: widget.title,
//         padding: const EdgeInsets.all(12.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: widget.readings.map((r) =>
//                   Expanded(
//                     child: Padding(
//                       padding: const EdgeInsets.only(right: 8.0),
//                       child: Text(
//                         r.label,
//                         style: const TextStyle(
//                             fontSize: 14, fontWeight: FontWeight.w600),
//                       ),
//                     ),
//                   )).toList(),
//             ),
//             const SizedBox(height: 8),
//
//             Row(
//               children: widget.readings.map((reading) =>
//                   Expanded(
//                     child: Padding(
//                       padding: const EdgeInsets.only(right: 8.0),
//                       child: TextFormField(
//                         controller: reading.controller,
//                         enabled: !dontKnowSelected,
//                         validator: (value) =>
//                         dontKnowSelected ? null : reading.validator?.call(value),
//                         inputFormatters: reading.formatter != null ? [reading.formatter!] : [],
//                         keyboardType: const TextInputType.numberWithOptions(decimal: true),
//                         decoration: InputDecoration(
//                           hintText: reading.hintText,
//                           suffixText: reading.suffixText,
//                           border: const OutlineInputBorder(),
//                         ),
//                         onChanged: (value) {
//                           if (dontKnowSelected) {
//                             setState(() => dontKnowSelected = false);
//                           }
//                           reading.onChanged?.call(value);
//                           widget.onSectionChanged?.call();
//                           Form.of(context)?.validate();
//                         },
//                       ),
//                     ),
//                   )).toList(),
//             ),
//
//             if (widget.showDontKnow)
//               Row(
//                 children: [
//                   Checkbox(
//                     activeColor: Colors.teal,
//                     value: dontKnowSelected,
//                     onChanged: (checked) {
//                       setState(() => dontKnowSelected = checked ?? false);
//
//                       if (dontKnowSelected) {
//                         for (var r in widget.readings) {
//                           r.controller.text = "88";
//                         }
//                       } else {
//                         for (var r in widget.readings) {
//                           r.controller.clear();
//                         }
//                       }
//
//                       widget.onSectionChanged?.call();
//                     },
//                   ),
//                   const Text("Don't know"),
//                 ],
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _MultiReadingInputSectionState extends State<MultiReadingInputSection> {
//   bool dontKnowSelected = false;
//
//   /// Reset Don't Know checkbox and clear all textfields
//   void _resetDontKnow() {
//     setState(() {
//       dontKnowSelected = false;
//       for (var r in widget.readings) {
//         r.controller.clear();
//       }
//     });
//     widget.onSectionChanged?.call();
//   }
//
//   @override
//   void didUpdateWidget(covariant MultiReadingInputSection oldWidget) {
//     super.didUpdateWidget(oldWidget);
//
//     // Reset DK if resetDontKnowId is 0
//     if (widget.resetDontKnowId == 0 && dontKnowSelected) {
//       _resetDontKnow();
//     }
//   }
//
//   /// Called whenever a text field changes
//   void _onFieldChanged(ReadingFieldData reading, String value) {
//     // If DK was checked and user types, uncheck DK
//     if (dontKnowSelected) {
//       _resetDontKnow();
//     }
//     reading.onChanged?.call(value);
//     widget.onSectionChanged?.call();
//     Form.of(context)?.validate();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // Only show DK if allowed (e.g., rdo_s5_q0 == 2) and resetDontKnowId != 0
//     final showDontKnowOption = widget.showDontKnow && widget.resetDontKnowId != 0;
//
//     // If DK was selected but now should be hidden, reset it
//     if (!showDontKnowOption && dontKnowSelected) {
//       _resetDontKnow();
//     }
//
//     return Container(
//       color: widget.isGrey ? Colors.grey[200] : Colors.transparent,
//       child: QuestionContainer(
//         label: widget.title,
//         padding: const EdgeInsets.all(12.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Labels row
//             Row(
//               children: widget.readings.map((reading) {
//                 return Expanded(
//                   child: Padding(
//                     padding: const EdgeInsets.only(right: 8.0),
//                     child: Text(
//                       reading.label,
//                       style: const TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                   ),
//                 );
//               }).toList(),
//             ),
//
//             const SizedBox(height: 8),
//
//             // Input fields row
//             Row(
//               children: widget.readings.map((reading) {
//                 return Expanded(
//                   child: Padding(
//                     padding: const EdgeInsets.only(right: 8.0),
//                     child: TextFormField(
//                       controller: reading.controller,
//                       enabled: !dontKnowSelected,
//                       validator: (value) {
//                         if (dontKnowSelected) return null;
//                         return reading.validator?.call(value);
//                       },
//                       inputFormatters:
//                       reading.formatter != null ? [reading.formatter!] : [],
//                       keyboardType:
//                       const TextInputType.numberWithOptions(decimal: true),
//                       decoration: InputDecoration(
//                         hintText: reading.hintText,
//                         suffixText: reading.suffixText,
//                         border: const OutlineInputBorder(),
//                       ),
//                       onChanged: (value) => _onFieldChanged(reading, value),
//                     ),
//                   ),
//                 );
//               }).toList(),
//             ),
//
//             // Don’t Know checkbox row
//             if (showDontKnowOption)
//               Row(
//                 children: [
//                   Checkbox(
//                     activeColor: Colors.teal,
//                     value: dontKnowSelected,
//                     onChanged: (checked) {
//                       setState(() => dontKnowSelected = checked ?? false);
//
//                       if (dontKnowSelected) {
//                         for (var r in widget.readings) {
//                           r.controller.text = "88"; // Don't Know code
//                         }
//                       } else {
//                         for (var r in widget.readings) {
//                           r.controller.clear();
//                         }
//                       }
//
//                       widget.onSectionChanged?.call();
//                     },
//                   ),
//                   const Text("Don't know"),
//                 ],
//               ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class _MultiReadingInputSectionState extends State<MultiReadingInputSection> {
  bool dontKnowSelected = false;
  bool hideReading1 = false;
  bool hideReading2 = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: widget.isGrey ? Colors.grey[200] : Colors.transparent,
      child: QuestionContainer(
        label: widget.title,
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: widget.readings.map((reading) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Text(
                      reading.label,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 8),

            Row(
              children: widget.readings.map((reading) {
                final index = widget.readings.indexOf(reading);
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: TextFormField(
                      controller: reading.controller,
                      enabled: !dontKnowSelected,

                      //obscureText: reading.obscure, //  Disable if DK
                      //obscureText: widget.readings.indexOf(reading) == 0 && hideFirstReading,
                      // obscureText: (widget.readings.indexOf(reading) == 0 && hideFirstReading) ||
                      //     (widget.readings.indexOf(reading) == 1 && hidesecondReading),
                      /// FIXED obscure logic
                      obscureText: reading.obscure &&
                          ((index == 0 && hideReading1) ||
                              (index == 1 && hideReading2)),
                      validator: (value) {
                        if (dontKnowSelected) return null; // skip validate
                        return reading.validator?.call(value);
                      },
                      inputFormatters:
                          reading.formatter != null ? [reading.formatter!] : [],
                      keyboardType:
                          const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        hintText: reading.hintText,
                        suffixText: reading.suffixText,
                        border: const OutlineInputBorder(),
                      ),
                      onChanged: (value) {
                        if (dontKnowSelected) {
                          setState(() => dontKnowSelected = false);
                        }
                        //  If second reading changes, hide first

                        // if (index == 1) {
                        //   setState(() {
                        //     hideFirstReading = value.isNotEmpty;
                        //   });
                        // }

                        /// Apply obscure behavior ONLY when enabled
                        if (reading.obscure) {
                          setState(() {
                            if (index == 0) {
                              hideReading1 = value.isNotEmpty;
                            } else if (index == 1) {
                              hideReading2 = value.isNotEmpty;
                            }
                          });
                        }
                        reading.onChanged?.call(value);
                        widget.onSectionChanged?.call();
                        Form.of(context)?.validate();
                      },
                    ),
                  ),
                );
              }).toList(),
            ),

            //  Single Don’t Know Option for whole section
            if (widget.showDontKnow)
              Row(
                children: [
                  Checkbox(
                    activeColor: Colors.teal,
                    value: dontKnowSelected,
                    onChanged: (checked) {
                      setState(() => dontKnowSelected = checked ?? false);

                      if (dontKnowSelected) {
                        for (var r in widget.readings) {
                          r.controller.text = "88";
                        }
                      } else {
                        for (var r in widget.readings) {
                          r.controller.clear();
                        }
                      }

                      widget.onSectionChanged?.call();
                    },
                  ),
                  const Text("Don't know"),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

// class MultiReadingInputSection extends StatelessWidget {
//   final String title;
//   final List<ReadingFieldData> readings;
//   // validator must have signature: (String key, String? value, {MaskTextInputFormatter? formatter})
//   //final String? Function(String key, String? value, {MaskTextInputFormatter? formatter}) validator;
//   final Function()? onSectionChanged;
//   final bool isGrey;
//
//   const MultiReadingInputSection({
//     Key? key,
//     required this.title,
//     required this.readings,
//     //required this.validator,
//     this.onSectionChanged,
//     this.isGrey = false,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: isGrey ? Colors.grey[200] : Colors.transparent,
//       child: QuestionContainer(
//         label: title,
//         padding: const EdgeInsets.all(12.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: readings.map((reading) {
//                 return Expanded(
//                   child: Padding(
//                     padding: const EdgeInsets.only(right: 8.0),
//                     child: Align(
//                       alignment: Alignment.centerLeft,
//                       child: Text(
//                         reading.label,
//                         style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
//                       ),
//                     ),
//                   ),
//                 );
//               }).toList(),
//             ),
//             const SizedBox(height: 8),
//             Row(
//               children: readings.map((reading) {
//                 final inputFormatters = <TextInputFormatter>[];
//                 if (reading.formatter != null) {
//                   inputFormatters.add(reading.formatter!);
//                 }
//
//                 return Expanded(
//                   child: Padding(
//                     padding: const EdgeInsets.only(right: 8.0),
//                     child: TextFormField(
//                       controller: reading.controller,
//                       // validator: (value) => validator(
//                       //   reading.fieldKey,
//                       //   value,
//                       //   formatter: reading.formatter,
//                       // ),
//                       // inputFormatters: inputFormatters,
//                       validator: (value) => reading.validator?.call(value),
//                       inputFormatters: [
//                         if (reading.formatter != null) reading.formatter!,
//                       ],
//                       keyboardType: const TextInputType.numberWithOptions(decimal: true),
//                       decoration: InputDecoration(
//                         hintText: reading.hintText,
//                         border: const OutlineInputBorder(),
//                         suffixText: reading.suffixText,
//                       ),
//                       onChanged: (value) {
//                         reading.onChanged?.call(value);
//                         onSectionChanged?.call();
//                         // Trigger validation immediately (optional - good UX)
//                         //Form.of(context)?.validate();
//                       },
//                     ),
//                   ),
//                 );
//               }).toList(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class MultiReadingInputSection extends StatelessWidget {
//   final String title;
//   final List<ReadingFieldData> readings;
//   final String? Function(String key, String? value) validator;
//   final List<TextInputFormatter> inputFormatters;
//   final Function()? onSectionChanged;
//   final bool isGrey;
//
//   const MultiReadingInputSection({
//     Key? key,
//     required this.title,
//     required this.readings,
//     required this.validator,
//     required this.inputFormatters,
//     this.onSectionChanged,
//     this.isGrey = false,
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: isGrey ? Colors.grey[200] : Colors.transparent, // ✅ same as RadioQuestion
//       child: QuestionContainer(
//         label: title, // ✅ same question handling as RadioQuestion
//         padding: const EdgeInsets.all(12.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: readings.map((reading) {
//                 return Expanded(
//                   child: Padding(
//                     padding: const EdgeInsets.only(right: 8.0),
//                     child: Align(
//                       alignment: Alignment.centerLeft,
//                       child: Text(
//                         reading.label,
//                         style: const TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ),
//                 );
//               }).toList(),
//             ),
//             const SizedBox(height: 8),
//             Row(
//               children: readings.map((reading) {
//                 return Expanded(
//                   child: Padding(
//                     padding: const EdgeInsets.only(right: 8.0),
//                     child: TextFormField(
//                       controller: reading.controller,
//                       // validator: (value) =>
//                       //     validator(reading.fieldKey, value),
//                       validator: (value) => validator(reading.fieldKey, value),
//
//                       inputFormatters: inputFormatters,
//                       keyboardType:
//                       const TextInputType.numberWithOptions(decimal: true),
//                       decoration: InputDecoration(
//                         hintText: reading.hintText,
//                         border: const OutlineInputBorder(),
//                         suffixText: reading.suffixText,
//                       ),
//                       onChanged: (value) {
//                         reading.onChanged?.call(value);
//                         onSectionChanged?.call();
//                       },
//                     ),
//                   ),
//                 );
//               }).toList(),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// Reusable Form Navigation Bar

class FormNavigation extends StatelessWidget {
  final VoidCallback onSave;
  final VoidCallback onHome;
  final VoidCallback onCancel;

  const FormNavigation({
    Key? key,
    required this.onSave,
    required this.onHome,
    required this.onCancel,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      child: MotionTabBar(
        initialSelectedTab: "Home",
        labels: const ["Save", "Home", "Cancel"],
        icons: const [
          Icons.sd_card_rounded,
          Icons.home,
          Icons.cancel_rounded,
        ],
        tabSize: 50,
        tabBarHeight: 55,
        textStyle: const TextStyle(
          fontSize: 15,
          color: Colors.black,
          fontWeight: FontWeight.w500,
        ),
        tabIconColor: const Color(0xff009688),
        tabIconSize: 28.0,
        tabIconSelectedSize: 26.0,
        tabSelectedColor: const Color(0xff009688),
        tabIconSelectedColor: Colors.teal,
        tabBarColor: Colors.white,
        onTabItemSelected: (int value) {
          if (value == 0) {
            onSave();
          } else if (value == 1) {
            onHome();
          } else if (value == 2) {
            onCancel();
          }
        },
      ),
    );
  }
}

// Reusable Assessment ID Input

class IdInput extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  //final String? Function(String?)? validator;
  final String? Function(String?, MaskTextInputFormatter?)? validator;
  final void Function(String)? onChanged;
  final bool readOnly;
  final bool isGrey;
  final Future<void> Function()? onPressed;
  final String? mask;
  final Map<String, RegExp>? filter;
  final bool enableBarcode;

  const IdInput({
    Key? key,
    required this.controller,
    required this.label,
    this.mask,
    this.filter,
    this.validator,
    this.onChanged,
    this.readOnly = false,
    this.isGrey = false,
    this.onPressed,
    this.enableBarcode = false,
  }) : super(key: key);

  @override
  State<IdInput> createState() => _IdInputState();
}

class _IdInputState extends State<IdInput> {
  MaskTextInputFormatter? maskFormatter;

  @override
  void initState() {
    super.initState();

    // ✅ Always initialize mask if provided (removed !enableBarcode condition)
    if (widget.mask != null && widget.filter != null) {
      maskFormatter = MaskTextInputFormatter(
        mask: widget.mask,
        filter: widget.filter!,
        type: MaskAutoCompletionType.lazy,
      );
    }
  }

  // ✅ Barcode scanning logic with mask applied
  Future<void> scanBarcode(BuildContext context) async {
    try {
      String barcodeScanRes = await FlutterBarcodeScanner.scanBarcode(
        '#ff6666',
        'Cancel',
        true,
        ScanMode.QR,
      );

      if (barcodeScanRes != '-1') {
        String finalValue = barcodeScanRes;

        // ✅ Apply mask if exists
        if (maskFormatter != null) {
          finalValue = maskFormatter!.maskText(barcodeScanRes);
        }

        widget.controller.text = finalValue;
        widget.onChanged?.call(finalValue);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Barcode scan failed: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextQuestion(
      label: widget.label,
      controller: widget.controller,
      hintText: widget.mask != null
          ? "Format must match: ${widget.mask}"
          : null,
      //validator: widget.validator,
      validator: widget.validator == null
          ? null
          : (value) {
        return widget.validator!(value, maskFormatter);
      },
      readOnly: widget.readOnly,
      textCapitalization: TextCapitalization.characters,
      inputFormatters: maskFormatter != null ? [maskFormatter!] : [],
      onChanged: widget.onChanged,
      prefixIcon: const Icon(Icons.edit, size: 25, color: Colors.teal),

      // ✅ Barcode button
      suffixIcon: widget.enableBarcode
          ? IconButton(
        icon: const Icon(Icons.qr_code_scanner,
            size: 30, color: Colors.teal),
        onPressed: () async {
          if (widget.onPressed != null) {
            await widget.onPressed!();
          } else {
            await scanBarcode(context);
          }
        },
      )
          : null,
    );
  }
}

// class IdInput extends StatefulWidget {
//   final TextEditingController controller;
//   final String label;
//   final String? Function(String?)? validator;
//   final void Function(String)? onChanged;
//   final bool readOnly;
//   final bool isGrey;
//   final Future<void> Function()? onPressed;
//   final String? mask;
//   final Map<String, RegExp>? filter;
//   final bool enableBarcode;
//
//   const IdInput({
//     Key? key,
//     required this.controller,
//     required this.label,
//     this.mask,
//     this.filter,
//     this.validator,
//     this.onChanged,
//     this.readOnly = false,
//     this.isGrey = false,
//     this.onPressed,
//     this.enableBarcode = false,
//   }) : super(key: key);
//
//   @override
//   State<IdInput> createState() => _IdInputState();
// }
//
// class _IdInputState extends State<IdInput> {
//   MaskTextInputFormatter? maskFormatter;
//
//   @override
//   void initState() {
//     super.initState();
//     if (widget.mask != null && widget.filter != null && !widget.enableBarcode) {
//       maskFormatter = MaskTextInputFormatter(
//         mask: widget.mask,
//         filter: widget.filter!,
//         type: MaskAutoCompletionType.lazy,
//       );
//     }
//   }
//
//   // Barcode scanning logic
//   Future<void> scanBarcode(BuildContext context) async {
//     try {
//       String barcodeScanRes = await FlutterBarcodeScanner.scanBarcode(
//         '#ff6666',
//         'Cancel',
//         true,
//         ScanMode.QR,
//       );
//
//       if (barcodeScanRes != '-1') {
//         widget.controller.text = barcodeScanRes;
//         widget.onChanged?.call(barcodeScanRes);
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Barcode scan failed: $e')),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return TextQuestion(
//       label: widget.label,
//       controller: widget.controller,
//       hintText: widget.mask != null && !widget.enableBarcode
//           ? "Format must match: ${widget.mask}"
//           : null,
//       validator: widget.validator,
//       readOnly: widget.readOnly,
//       textCapitalization: TextCapitalization.characters,
//       inputFormatters: maskFormatter != null ? [maskFormatter!] : [],
//       onChanged: widget.onChanged,
//       //prefixIcon: const Icon(Icons.abc, size: 45, color: Colors.teal),
//       prefixIcon: const Icon(Icons.edit, size: 25, color: Colors.teal),
//       suffixIcon: widget.enableBarcode
//           ? IconButton(
//               icon: const Icon(Icons.qr_code_scanner,
//                   size: 30, color: Colors.teal),
//               onPressed: () async {
//                 if (widget.onPressed != null) {
//                   await widget.onPressed!();
//                 } else {
//                   await scanBarcode(context);
//                 }
//               },
//             )
//           : null,
//     );
//   }
// }

// class IdInput extends StatelessWidget {
//   final TextEditingController controller;
//   final String label;
//   final String? Function(String?)? validator;
//   final void Function(String)? onChanged;
//   final bool readOnly;
//   final bool isGrey;
//   final Future<void> Function()? onPressed;
//
//   //  Optional mask
//   final String? mask;
//   final Map<String, RegExp>? filter;
//
//   //  Toggle barcode mode
//   final bool enableBarcode;
//
//   const IdInput({
//     Key? key,
//     required this.controller,
//     required this.label,
//     this.mask,
//     this.filter,
//     this.validator,
//     this.onChanged,
//     this.readOnly = false,
//     this.isGrey = false,
//     this.onPressed,
//     this.enableBarcode = false,
//
//   }) : super(key: key);
//
//   // Barcode scanning logic
//   Future<void> scanBarcode(BuildContext context) async {
//     try {
//       String barcodeScanRes = await FlutterBarcodeScanner.scanBarcode(
//         '#ff6666',
//         'Cancel',
//         true,
//         ScanMode.QR,
//       );
//
//       if (barcodeScanRes != '-1') {
//         controller.text = barcodeScanRes;
//         if (onChanged != null) {
//           onChanged!(barcodeScanRes);
//         }
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Barcode scan failed: $e')),
//       );
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final maskFormatter = (mask != null && filter != null && !enableBarcode)
//         ? MaskTextInputFormatter(
//       mask: mask,
//       filter: filter!,
//       type: MaskAutoCompletionType.lazy,
//     )
//         : null;
//
//     return TextQuestion(
//       label: label,
//       controller: controller,
//       hintText: mask != null && !enableBarcode
//           ? "Format must match: $mask"
//           : null,
//       validator: validator,
//       readOnly: readOnly,
//       textCapitalization: TextCapitalization.characters,
//       inputFormatters: maskFormatter != null ? [maskFormatter] : [],
//       onChanged: onChanged,
//
//       //  Keep left icon same
//       prefixIcon: const Icon(Icons.abc, size: 45, color: Colors.teal),
//
//       //  Add barcode scanner icon ONLY when enabled (right side)
//       suffixIcon: enableBarcode
//           ? IconButton(
//         icon: const Icon(Icons.qr_code_scanner,
//             size: 30, color: Colors.teal),
//         onPressed: () async {
//           if (onPressed != null) {
//             await onPressed!(); // use custom scanner if passed
//           } else {
//             await scanBarcode(context); // fallback internal scanner
//           }
//         },
//       )
//           : null,
//     );
//   }
// }

// Reusable Date Input Question (checked)
enum DateInputMode {
  pickerOnly, // only date picker
  readOnly, // locked: no typing, no picker
}

class DateQuestion extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? hintText;
  final String? errorText;
  final bool isGrey;
  final DateInputMode mode; // allow typing manually
  final String dateFormat;
  final DateTime? firstDate; // minimum date
  final DateTime? lastDate; // maximum date// format to display
  final String? Function(String?)? validator;
  final void Function(String)? onChanged; //  Add this line
  final void Function()? onInit; // Add this line

  const DateQuestion({
    Key? key,
    required this.label,
    required this.controller,
    this.hintText,
    this.errorText,
    this.isGrey = false,
    this.mode = DateInputMode.pickerOnly,
    this.dateFormat = 'dd-MM-yyyy',
    this.firstDate,
    this.lastDate,
    this.validator,
    this.onChanged,
    this.onInit, // Add this line
  }) : super(key: key);

  Future<void> _selectDate(BuildContext context) async {
    final DateTime now = DateTime.now();
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: firstDate ?? DateTime(1900),
      lastDate: lastDate ?? DateTime.now(),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Colors.teal, // Header background color
              onPrimary: Colors.white, // Header text color
              onSurface: Colors.teal, // Calendar day text color
            ),
            dialogBackgroundColor: Colors.white,
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      final formattedDate = DateFormat(dateFormat).format(pickedDate);
      controller.text = formattedDate;
      onChanged?.call(formattedDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    onInit?.call();
    return QuestionContainer(
      label: label,
      child: Material(
        elevation: 2.0,
        borderRadius: const BorderRadius.all(Radius.circular(30)),
        child: TextFormField(
          controller: controller,
          readOnly: mode == DateInputMode.pickerOnly ||
              mode == DateInputMode.readOnly,
          enabled: mode != DateInputMode.readOnly,
          // disable full interaction in readOnly // if editable false, open only picker
          validator: validator,
          onTap: () async {
            if (mode == DateInputMode.pickerOnly) {
              FocusScope.of(context).unfocus();
              await _selectDate(context);
            }
          },
          cursorColor: Colors.teal,
          decoration: InputDecoration(
            hintText: hintText,
            prefixIcon: isGrey
                ? Container(
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(30),
                        bottomLeft: Radius.circular(30),
                      ),
                    ),
                    child: const Icon(Icons.calendar_month,
                        size: 30, color: Colors.teal),
                  )
                : const Icon(Icons.calendar_month,
                    size: 30, color: Colors.teal),
            filled: isGrey,
            fillColor: isGrey ? Colors.grey[300] : null,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(30),
              borderSide: isGrey ? BorderSide.none : const BorderSide(),
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 25, vertical: 13),
            errorText: errorText,
          ),
        ),
      ),
    );
  }
}

// Reusable Time Input Question
enum TimeInputMode {
  pickerOnly, // only time picker
  readOnly, // locked: no typing, no picker
  nowOnClick, // set current time on click
}

class TimeQuestion extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? hintText;
  final String? errorText;
  final bool isGrey;
  final TimeInputMode mode;
  final bool is24HourFormat;
  final TimeOfDay? initialTime;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final bool autoNow;
  final void Function()? onInit; // Add this line

  const TimeQuestion({
    Key? key,
    required this.label,
    required this.controller,
    this.hintText,
    this.errorText,
    this.isGrey = false,
    this.mode = TimeInputMode.pickerOnly,
    this.is24HourFormat = true,
    this.initialTime,
    this.validator,
    this.onChanged,
    this.autoNow = false,
    this.onInit, // Add this line
  }) : super(key: key);

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay now = initialTime ?? TimeOfDay.now();
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: now,
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(alwaysUse24HourFormat: is24HourFormat),
          child: Theme(
            data: Theme.of(context).copyWith(
              colorScheme: const ColorScheme.light(
                primary: Colors.teal,
                onPrimary: Colors.white,
                onSurface: Colors.teal,
              ),
              dialogBackgroundColor: Colors.white,
            ),
            child: child!,
          ),
        );
      },
    );

    if (pickedTime != null) {
      _setFormattedTime(pickedTime);
    }
  }

  void _setFormattedTime(TimeOfDay time) {
    String formattedTime;
    if (is24HourFormat) {
      final hour = time.hour.toString().padLeft(2, '0');
      final minute = time.minute.toString().padLeft(2, '0');
      formattedTime = '$hour:$minute';
    } else {
      final hour12 = time.hourOfPeriod.toString().padLeft(2, '0');
      final minute = time.minute.toString().padLeft(2, '0');
      final period = time.period == DayPeriod.am ? 'AM' : 'PM';
      formattedTime = '$hour12:$minute $period';
    }
    controller.text = formattedTime;
    onChanged?.call(formattedTime);
  }

  @override
  Widget build(BuildContext context) {
    onInit?.call();
    return QuestionContainer(
      label: label,
      child: Column(
        // <-- CHANGED: Wrap Material in Column
        crossAxisAlignment: CrossAxisAlignment.start,
        // <-- optional for alignment
        children: [
          Material(
            elevation: 2.0,
            borderRadius: const BorderRadius.all(Radius.circular(30)),
            child: TextFormField(
              controller: controller,
              readOnly: mode == TimeInputMode.pickerOnly ||
                  mode == TimeInputMode.readOnly ||
                  mode == TimeInputMode.nowOnClick,
              enabled: mode != TimeInputMode.readOnly,
              validator: validator,
              onTap: () async {
                if (mode == TimeInputMode.pickerOnly) {
                  FocusScope.of(context).unfocus();
                  await _selectTime(context);
                } else if (mode == TimeInputMode.nowOnClick) {
                  FocusScope.of(context).unfocus();
                  _setFormattedTime(TimeOfDay.now());
                }
              },
              cursorColor: Colors.teal,
              decoration: InputDecoration(
                hintText: hintText,
                prefixIcon: isGrey
                    ? Container(
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(30),
                            bottomLeft: Radius.circular(30),
                          ),
                        ),
                        child: const Icon(Icons.access_time,
                            size: 30, color: Colors.teal),
                      )
                    : const Icon(Icons.access_time,
                        size: 30, color: Colors.teal),
                filled: isGrey,
                fillColor: isGrey ? Colors.grey[300] : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: isGrey ? BorderSide.none : const BorderSide(),
                ),

                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 25, vertical: 13),
                //errorText: errorText,
              ),
            ),
          ),
          const SizedBox(height: 4), // <-- optional spacing

          // <-- CHANGED: Show error outside using your ErrorText class
          ErrorText(
            error: errorText,
            padding: const EdgeInsets.only(top: 4.0),
          ),
        ],
      ),
    );
  }
}

// Reusable Error Display Widget
class ErrorText extends StatelessWidget {
  final String? error;
  final EdgeInsetsGeometry padding;

  const ErrorText({
    Key? key,
    this.error,
    this.padding = const EdgeInsets.only(top: 8.0),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return error != null
        ? Padding(
            padding: padding,
            child: Text(
              error!,
              style: const TextStyle(color: Colors.red, fontSize: 16),
            ),
          )
        : const SizedBox.shrink();
  }
}

class DialogHelper {
  static void showValidationDialog({
    required BuildContext context,
    required String message,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
        backgroundColor: Theme.of(context).colorScheme.surface,
        title: Text(
          "Validation Error",
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Theme.of(context).colorScheme.error,
                fontWeight: FontWeight.bold,
              ),
        ),
        content: Text(
          message,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
              ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0, bottom: 8.0),
            child: TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.primary,
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text("OK"),
            ),
          ),
        ],
      ),
    );
  }
}

class FormSubHeading extends StatelessWidget {
  final String subtitle;
  final Color textColor;
  final double fontSize;
  final FontWeight fontWeight;
  final EdgeInsetsGeometry margin;

  const FormSubHeading({
    Key? key,
    required this.subtitle,
    this.textColor = Colors.black87,
    this.fontSize = 18,
    this.fontWeight = FontWeight.w600,
    this.margin = const EdgeInsets.symmetric(horizontal: 10, vertical: 8.0),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      child: Text(
        subtitle,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: textColor,
        ),
      ),
    );
  }
}

class TextQuestionWithCheckboxes extends StatefulWidget {
  final String label;
  final TextEditingController controller;
  final String? hintText;
  final String? errorText;
  final bool isGrey;
  final int maxDigits; // e.g. 2 => 2 digits allowed, 3 => 3 digits
  final bool showDontKnow; // if true, show "Don't Know (88)" checkbox
  final bool showNA; // if true, show "NA (99)" checkbox
  final bool showNo; // if true, show "No (00)" checkbox
  final String? Function(String?)? validator;
  final bool readonly;
  final String? dkValue;
  final String? naValue;
  final String? noValue;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType inputType; // Added to specify input type
  final List<TextInputFormatter>? inputFormatters; // Added for custom formatters

  const TextQuestionWithCheckboxes({
    Key? key,
    required this.label,
    required this.controller,
    this.hintText,
    this.errorText,
    this.isGrey = false,
    this.maxDigits = 2,
    this.showDontKnow = true,
    this.showNA = true,
    this.showNo = true,
    this.validator,
    this.readonly = false,
    this.prefixIcon,
    this.suffixIcon,
    this.dkValue = "88",
    this.naValue = "99",
    this.noValue = "00",
    this.inputType = TextInputType.text, // Default to text input
    this.inputFormatters, // Optional custom formatters
  }) : super(key: key);

  @override
  State<TextQuestionWithCheckboxes> createState() =>
      _TextQuestionWithCheckboxesState();
}

class _TextQuestionWithCheckboxesState
    extends State<TextQuestionWithCheckboxes> {
  bool dontKnowChecked = false;
  bool naChecked = false;
  bool noChecked = false;

  void _clearAll() {
    dontKnowChecked = false;
    naChecked = false;
    noChecked = false;
    widget.controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    //--Auto-select checkboxes on update based on controller value
    if (widget.controller.text == widget.dkValue &&
        !dontKnowChecked &&
        widget.showDontKnow) {
      dontKnowChecked = true;
      naChecked = false;
      noChecked = false;
    } else if (widget.controller.text == widget.naValue &&
        !naChecked &&
        widget.showNA) {
      naChecked = true;
      dontKnowChecked = false;
      noChecked = false;
    } else if (widget.controller.text == widget.noValue &&
        !noChecked &&
        widget.showNo) {
      noChecked = true;
      dontKnowChecked = false;
      naChecked = false;
    }

    return QuestionContainer(
      label: widget.label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // The text field
          Material(
            elevation: 2.0,
            borderRadius: const BorderRadius.all(Radius.circular(30)),
            child: TextFormField(
              controller: widget.controller,
              readOnly:
              widget.readonly || dontKnowChecked || naChecked || noChecked,
              validator: (value) {
                final trimmed = value?.trim();
                if ((trimmed == widget.dkValue && widget.showDontKnow) ||
                    (trimmed == widget.naValue && widget.showNA) ||
                    (trimmed == widget.noValue && widget.showNo)) {
                  return null; // Skip validation for predefined codes
                }
                if ((dontKnowChecked && widget.showDontKnow) ||
                    (naChecked && widget.showNA) ||
                    (noChecked && widget.showNo)) {
                  return null; // Skip validation if checkbox is selected
                }
                return widget.validator?.call(value);
              },
              keyboardType: widget.inputType, // Use the specified input type
              inputFormatters: widget.inputFormatters ??
                  (widget.inputType == TextInputType.number
                      ? [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(widget.maxDigits),
                  ]
                      : widget.inputType == TextInputType.numberWithOptions(decimal: true)
                      ? [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                    LengthLimitingTextInputFormatter(widget.maxDigits),
                  ]
                      : []), // Default formatters for number/float
              cursorColor: Colors.teal,
              decoration: InputDecoration(
                hintText: widget.hintText,
                prefixIcon: widget.isGrey
                    ? Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      bottomLeft: Radius.circular(30),
                    ),
                  ),
                  child: widget.prefixIcon,
                )
                    : widget.prefixIcon,
                suffixIcon: widget.suffixIcon,
                filled: widget.isGrey,
                fillColor: widget.isGrey ? Colors.grey[300] : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide:
                  widget.isGrey ? BorderSide.none : const BorderSide(),
                ),
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 25, vertical: 13),
                errorText: widget.errorText,
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Checkboxes Row
          if (widget.showDontKnow || widget.showNA || widget.showNo)
            Wrap(
              children: [
                if (widget.showDontKnow)
                  CheckboxListTile(
                    dense: true,
                    title: Text("Don't Know (${widget.dkValue})"),
                    value: dontKnowChecked,
                    onChanged: widget.readonly
                        ? null
                        : (val) {
                      setState(() {
                        if (val == true) {
                          _clearAll();
                          dontKnowChecked = true;
                          widget.controller.text =
                              widget.dkValue.toString();
                        } else {
                          dontKnowChecked = false;
                          widget.controller.clear();
                        }
                      });
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                if (widget.showNA)
                  CheckboxListTile(
                    dense: true,
                    title: Text("NA (${widget.naValue})"),
                    value: naChecked,
                    onChanged: widget.readonly
                        ? null
                        : (val) {
                      setState(() {
                        if (val == true) {
                          _clearAll();
                          naChecked = true;
                          widget.controller.text =
                              widget.naValue.toString();
                        } else {
                          naChecked = false;
                          widget.controller.clear();
                        }
                      });
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                if (widget.showNo)
                  CheckboxListTile(
                    dense: true,
                    title: Text("No (${widget.noValue})"),
                    value: noChecked,
                    onChanged: widget.readonly
                        ? null
                        : (val) {
                      setState(() {
                        if (val == true) {
                          _clearAll();
                          noChecked = true;
                          widget.controller.text = widget.noValue!;
                        } else {
                          noChecked = false;
                          widget.controller.clear();
                        }
                      });
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
              ],
            ),
        ],
      ),
    );
  }
}

// class TextQuestionWithCheckboxes extends StatefulWidget {
//   final String label;
//   final TextEditingController controller;
//   final String? hintText;
//   final String? errorText;
//   final bool isGrey;
//   final int maxDigits; // e.g. 2 => 2 digits allowed, 3 => 3 digits
//   final bool showDontKnow; // if true, show "Don't Know (88)" checkbox
//   final bool showNA; // if true, show "NA (99)" checkbox
//   final bool showNo; // if true, show "No (00)" checkbox
//   final String? Function(String?)? validator;
//   final bool readonly;
//   final String? dkValue;
//   final String? naValue;
//   final String? noValue;
//   final Widget? prefixIcon;
//   final Widget? suffixIcon;
//
//   const TextQuestionWithCheckboxes({
//     Key? key,
//     required this.label,
//     required this.controller,
//     this.hintText,
//     this.errorText,
//     this.isGrey = false,
//     this.maxDigits = 2,
//     this.showDontKnow = true,
//     this.showNA = true,
//     this.showNo = true,
//     this.validator,
//     this.readonly = false,
//     this.prefixIcon,
//     this.suffixIcon,
//     this.dkValue = "88",
//     this.naValue = "99",
//     this.noValue = "00",
//     required TextInputType keyboardType,
//     required List<LengthLimitingTextInputFormatter> inputFormatters,
//   }) : super(key: key);
//
//   @override
//   State<TextQuestionWithCheckboxes> createState() =>
//       _TextQuestionWithCheckboxesState();
// }
//
// class _TextQuestionWithCheckboxesState
//     extends State<TextQuestionWithCheckboxes> {
//   bool dontKnowChecked = false;
//   bool naChecked = false;
//   bool noChecked = false;
//
//   void _clearAll() {
//     dontKnowChecked = false;
//     naChecked = false;
//     noChecked = false;
//     widget.controller.clear();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     //--Auto-select checkboxes on update based on controller value
//     if (widget.controller.text == widget.dkValue &&
//         !dontKnowChecked &&
//         widget.showDontKnow) {
//       dontKnowChecked = true;
//       naChecked = false;
//       noChecked = false;
//     } else if (widget.controller.text == widget.naValue &&
//         !naChecked &&
//         widget.showNA) {
//       naChecked = true;
//       dontKnowChecked = false;
//       noChecked = false;
//     } else if (widget.controller.text == widget.noValue &&
//         !noChecked &&
//         widget.showNo) {
//       noChecked = true;
//       dontKnowChecked = false;
//       naChecked = false;
//     }
//
//     return QuestionContainer(
//       label: widget.label,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // The text field
//           Material(
//             elevation: 2.0,
//             borderRadius: const BorderRadius.all(Radius.circular(30)),
//             child: TextFormField(
//               controller: widget.controller,
//               readOnly:
//                   widget.readonly || dontKnowChecked || naChecked || noChecked,
//               validator: (value) {
//                 final trimmed = value?.trim();
//                 if ((trimmed == widget.dkValue && widget.showDontKnow) ||
//                     (trimmed == widget.naValue && widget.showNA) ||
//                     (trimmed == widget.noValue && widget.showNo)) {
//                   return null; // Skip validation for predefined codes
//                 }
//                 if ((dontKnowChecked && widget.showDontKnow) ||
//                     (naChecked && widget.showNA) ||
//                     (noChecked && widget.showNo)) {
//                   return null; // Skip validation if checkbox is selected
//                 }
//                 return widget.validator?.call(value);
//               },
//               keyboardType: TextInputType.number,
//               inputFormatters: [
//                 FilteringTextInputFormatter.digitsOnly,
//                 LengthLimitingTextInputFormatter(widget.maxDigits),
//               ],
//               cursorColor: Colors.teal,
//               decoration: InputDecoration(
//                 hintText: widget.hintText,
//                 prefixIcon: widget.isGrey
//                     ? Container(
//                         decoration: BoxDecoration(
//                           color: Colors.grey[300],
//                           borderRadius: const BorderRadius.only(
//                             topLeft: Radius.circular(30),
//                             bottomLeft: Radius.circular(30),
//                           ),
//                         ),
//                         child: widget.prefixIcon,
//                       )
//                     : widget.prefixIcon,
//                 suffixIcon: widget.suffixIcon,
//                 filled: widget.isGrey,
//                 fillColor: widget.isGrey ? Colors.grey[300] : null,
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(30),
//                   borderSide:
//                       widget.isGrey ? BorderSide.none : const BorderSide(),
//                 ),
//                 contentPadding:
//                     const EdgeInsets.symmetric(horizontal: 25, vertical: 13),
//                 errorText: widget.errorText,
//               ),
//             ),
//           ),
//           const SizedBox(height: 8),
//
//           // Checkboxes Row
//           if (widget.showDontKnow || widget.showNA || widget.showNo)
//             Wrap(
//               children: [
//                 if (widget.showDontKnow)
//                   CheckboxListTile(
//                     dense: true,
//                     title: Text("Don't Know (${widget.dkValue})"),
//                     value: dontKnowChecked,
//                     onChanged: widget.readonly
//                         ? null
//                         : (val) {
//                             setState(() {
//                               if (val == true) {
//                                 _clearAll();
//                                 dontKnowChecked = true;
//                                 widget.controller.text =
//                                     widget.dkValue.toString();
//                               } else {
//                                 dontKnowChecked = false;
//                                 widget.controller.clear();
//                               }
//                             });
//                           },
//                     controlAffinity: ListTileControlAffinity.leading,
//                   ),
//                 if (widget.showNA)
//                   CheckboxListTile(
//                     dense: true,
//                     title: Text("NA (${widget.naValue})"),
//                     value: naChecked,
//                     onChanged: widget.readonly
//                         ? null
//                         : (val) {
//                             setState(() {
//                               if (val == true) {
//                                 _clearAll();
//                                 naChecked = true;
//                                 widget.controller.text =
//                                     widget.naValue.toString();
//                               } else {
//                                 naChecked = false;
//                                 widget.controller.clear();
//                               }
//                             });
//                           },
//                     controlAffinity: ListTileControlAffinity.leading,
//                   ),
//                 if (widget.showNo)
//                   CheckboxListTile(
//                     dense: true,
//                     title: Text("No (${widget.noValue})"),
//                     value: noChecked,
//                     onChanged: widget.readonly
//                         ? null
//                         : (val) {
//                             setState(() {
//                               if (val == true) {
//                                 _clearAll();
//                                 noChecked = true;
//                                 widget.controller.text = widget.noValue!;
//                               } else {
//                                 noChecked = false;
//                                 widget.controller.clear();
//                               }
//                             });
//                           },
//                     controlAffinity: ListTileControlAffinity.leading,
//                   ),
//               ],
//             ),
//         ],
//       ),
//     );
//   }
// }

class MultiReadingInputSectionTemp extends StatefulWidget {
  final String title;
  final List<ReadingFieldData> readings;
  final Function()? onSectionChanged;
  final bool isGrey;
  final bool showDontKnow;
  final bool initialDontKnow; // Optional initial state

  const MultiReadingInputSectionTemp({
    Key? key,
    required this.title,
    required this.readings,
    this.onSectionChanged,
    this.isGrey = false,
    this.showDontKnow = false,
    this.initialDontKnow = false,
  }) : super(key: key);

  @override
  State<MultiReadingInputSectionTemp> createState() =>
      _MultiReadingInputSectionTempState();
}

class _MultiReadingInputSectionTempState
    extends State<MultiReadingInputSectionTemp> {
  bool dontKnowSelected = false;
  bool hideReading1 = false;
  bool hideReading2 = false;

  @override
  void initState() {
    super.initState();

    dontKnowSelected = widget.initialDontKnow ||
        widget.readings.any((r) {
          final text = r.controller.text.trim();
          return text == "88";
        });

    if (dontKnowSelected) {
      for (var r in widget.readings) {
        r.controller.text = "88";

      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: widget.isGrey ? Colors.grey[200] : Colors.transparent,
      child: QuestionContainer(
        label: widget.title,
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Labels Row
            Row(
              children: widget.readings.map((reading) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Text(
                      reading.label,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 8),

            // TextFields Row
            Row(
              children: widget.readings.map((reading) {
                final index = widget.readings.indexOf(reading);
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: TextFormField(
                      controller: reading.controller,
                      enabled: !dontKnowSelected,
                      obscureText: reading.obscure &&
                          ((index == 0 && hideReading1) ||
                              (index == 1 && hideReading2)),
                      validator: (value) {
                        if (dontKnowSelected) return null;
                        return reading.validator?.call(value);
                      },
                      inputFormatters: reading.formatter != null
                          ? [reading.formatter!]
                          : [],
                      keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                      decoration: InputDecoration(
                        hintText: reading.hintText,
                        suffixText: reading.suffixText,
                        border: const OutlineInputBorder(),
                      ),
                      onChanged: (value) {
                        // Uncheck DontKnow if user edits
                        if (dontKnowSelected) {
                          setState(() => dontKnowSelected = false);
                        }

                        // Hide readings if obscure
                        if (reading.obscure) {
                          setState(() {
                            if (index == 0) hideReading1 = value.isNotEmpty;
                            if (index == 1) hideReading2 = value.isNotEmpty;
                          });
                        }

                        reading.onChanged?.call(value);
                        widget.onSectionChanged?.call();
                        Form.of(context)?.validate();
                      },
                    ),
                  ),
                );
              }).toList(),
            ),

            // Don't Know Checkbox
            if (widget.showDontKnow)
              Row(
                children: [
                  Checkbox(
                    activeColor: Colors.teal,
                    value: dontKnowSelected,
                    onChanged: (checked) {
                      setState(() => dontKnowSelected = checked ?? false);

                      if (dontKnowSelected) {
                        for (var r in widget.readings) {
                          r.controller.text = "88";
                        }
                      } else {
                        for (var r in widget.readings) {
                          r.controller.clear();
                        }
                      }

                      widget.onSectionChanged?.call();
                    },
                  ),
                  const Text("Don't know"),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

// will be check leter with TextQuestionWithCheckboxes
// class TextQuestionWithCheckboxes extends StatefulWidget {
//   final String label;
//   final TextEditingController controller;
//   final String? hintText;
//   final String? errorText;
//   final bool isGrey;
//   final int maxDigits; // e.g. 2 => 2 digits allowed, 3 => 3 digits
//   final bool showDontKnow; // if true, show "Don't Know (88)" checkbox
//   final bool showNA; // if true, show "NA (99)" checkbox
//   final bool showNo; // if true, show "No (00)" checkbox
//   final String? Function(String?)? validator;
//
//   const TextQuestionWithCheckboxes({
//     Key? key,
//     required this.label,
//     required this.controller,
//     this.hintText,
//     this.errorText,
//     this.isGrey = false,
//     this.maxDigits = 2,
//     this.showDontKnow = true,
//     this.showNA = true,
//     this.showNo = true,
//     this.validator,
//   }) : super(key: key);
//
//   @override
//   State<TextQuestionWithCheckboxes> createState() =>
//       _TextQuestionWithCheckboxesState();
// }
//
// class _TextQuestionWithCheckboxesState
//     extends State<TextQuestionWithCheckboxes> {
//   bool dontKnowChecked = false;
//   bool naChecked = false;
//   bool noChecked = false;
//
//   void _clearAll() {
//     dontKnowChecked = false;
//     naChecked = false;
//     noChecked = false;
//     widget.controller.clear();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return QuestionContainer(
//       label: widget.label,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // The text field
//           Material(
//             elevation: 2.0,
//             color: Colors.red,
//             borderRadius: const BorderRadius.all(Radius.circular(30)),
//             child: TextFormField(
//               controller: widget.controller,
//               readOnly: dontKnowChecked || naChecked || noChecked,
//               validator: widget.validator,
//               keyboardType: TextInputType.number,
//               inputFormatters: [
//                 FilteringTextInputFormatter.digitsOnly,
//                 LengthLimitingTextInputFormatter(widget.maxDigits),
//               ],
//               cursorColor: Colors.teal,
//               decoration: InputDecoration(
//                 hintText: widget.hintText,
//                 filled: true,
//                 fillColor: widget.isGrey ? Colors.grey[300] : null,
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(30),
//                   borderSide:
//                   widget.isGrey ? BorderSide.none : const BorderSide(),
//                 ),
//                 contentPadding:
//                 const EdgeInsets.symmetric(horizontal: 25, vertical: 13),
//                 errorText: widget.errorText,
//               ),
//             ),
//           ),
//           const SizedBox(height: 8),
//
//           // Checkboxes Row
//           if (widget.showDontKnow || widget.showNA || widget.showNo)
//             Wrap(
//               children: [
//                 if (widget.showDontKnow)
//                   CheckboxListTile(
//                     dense: true,
//                     title: const Text("Don't Know (88)"),
//                     value: dontKnowChecked,
//                     onChanged: (val) {
//                       setState(() {
//                         if (val == true) {
//                           _clearAll();
//                           dontKnowChecked = true;
//                           widget.controller.text = "88";
//                         } else {
//                           dontKnowChecked = false;
//                           widget.controller.clear();
//                         }
//                       });
//                     },
//                     controlAffinity: ListTileControlAffinity.leading,
//                   ),
//                 if (widget.showNA)
//                   CheckboxListTile(
//                     dense: true,
//                     title: const Text("NA (99)"),
//                     value: naChecked,
//                     onChanged: (val) {
//                       setState(() {
//                         if (val == true) {
//                           _clearAll();
//                           naChecked = true;
//                           widget.controller.text = "99";
//                         } else {
//                           naChecked = false;
//                           widget.controller.clear();
//                         }
//                       });
//                     },
//                     controlAffinity: ListTileControlAffinity.leading,
//                   ),
//                 if (widget.showNo)
//                   CheckboxListTile(
//                     dense: true,
//                     title: const Text("No (00)"),
//                     value: noChecked,
//                     onChanged: (val) {
//                       setState(() {
//                         if (val == true) {
//                           _clearAll();
//                           noChecked = true;
//                           widget.controller.text = "00";
//                         } else {
//                           noChecked = false;
//                           widget.controller.clear();
//                         }
//                       });
//                     },
//                     controlAffinity: ListTileControlAffinity.leading,
//                   ),
//               ],
//             ),
//         ],
//       ),
//     );
//   }
// }
