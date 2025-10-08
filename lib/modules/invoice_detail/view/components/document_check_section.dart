import 'package:flutter/material.dart';
import 'package:hk_circle/design/components/document_summary_widget.dart';
import 'package:hk_circle/modules/invoice_detail/view/model/detail_ui_model.dart';

class DocumentCheckSection extends StatelessWidget {
  final DocumenCheck documentCheck;

  const DocumentCheckSection({super.key, required this.documentCheck});

  @override
  Widget build(BuildContext context) {
    return DocumentSummaryWidget(
      belumDitandai: documentCheck.notMarked,
      valid: documentCheck.valid,
      tidakValid: documentCheck.invalid,
    );
  }
}
