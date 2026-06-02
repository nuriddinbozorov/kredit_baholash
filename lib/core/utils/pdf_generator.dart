import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../domain/entities/assessment.dart';
import '../../domain/entities/client.dart';
import '../../domain/entities/financial_profile.dart';
import '../../domain/entities/loan_application.dart';
import 'formatters.dart';

class PdfGenerator {
  static Future<void> generateAssessmentReport({
    required Assessment assessment,
    required Client? client,
    required FinancialProfile? profile,
    required LoanApplication? application,
  }) async {
    final pdf = pw.Document();
    final font = await PdfGoogleFonts.notoSansRegular();
    final fontBold = await PdfGoogleFonts.notoSansBold();

    final riskColor = switch (assessment.riskCategory) {
      'low' => PdfColors.green700,
      'high' => PdfColors.red700,
      _ => PdfColors.orange700,
    };

    final decisionLabel = switch (assessment.decision) {
      'approve' => 'TASDIQLASH TAVSIYA ETILADI',
      'reject' => 'RAD ETISH TAVSIYA ETILADI',
      _ => "QO'LDA KO'RIB CHIQISH",
    };

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        theme: pw.ThemeData.withFont(base: font, bold: fontBold),
        build: (context) => [
          // Header
          pw.Container(
            padding: const pw.EdgeInsets.all(16),
            decoration: pw.BoxDecoration(
              color: PdfColor.fromHex('#2563EB'),
              borderRadius: pw.BorderRadius.circular(8),
            ),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Text(
                      'KREDIT BAHOLASH HISOBOTI',
                      style: pw.TextStyle(
                        font: fontBold,
                        fontSize: 16,
                        color: PdfColors.white,
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      'Ariza #${assessment.applicationId}',
                      style: pw.TextStyle(fontSize: 12, color: PdfColors.white),
                    ),
                  ],
                ),
                pw.Text(
                  AppFormatters.dateTime(assessment.createdAt),
                  style: pw.TextStyle(fontSize: 11, color: PdfColors.white),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 16),

          // Risk qaror
          pw.Container(
            padding: const pw.EdgeInsets.all(12),
            decoration: pw.BoxDecoration(
              color: riskColor,
              borderRadius: pw.BorderRadius.circular(6),
            ),
            child: pw.Row(
              mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
              children: [
                pw.Text(
                  decisionLabel,
                  style: pw.TextStyle(
                    font: fontBold,
                    fontSize: 14,
                    color: PdfColors.white,
                  ),
                ),
                pw.Text(
                  'Risk bali: ${assessment.riskScore}/100',
                  style: pw.TextStyle(
                    font: fontBold,
                    fontSize: 14,
                    color: PdfColors.white,
                  ),
                ),
              ],
            ),
          ),
          pw.SizedBox(height: 16),

          // Mijoz ma'lumotlari
          if (client != null) ...[
            _sectionTitle('MIJOZ MA\'LUMOTLARI', fontBold),
            _table([
              ['To\'liq ism', client.fullName],
              ['Yosh', '${client.age} yosh'],
              ['Jinsi', client.gender == 'male' ? 'Erkak' : 'Ayol'],
              ['Ta\'lim', client.educationLevel.replaceAll('_', ' ')],
              ['Ish holati', client.employmentStatus.replaceAll('_', ' ')],
              ['Hudud', client.region.replaceAll('_', ' ')],
              ['Telefon', client.phone],
            ], font, fontBold),
            pw.SizedBox(height: 12),
          ],

          // Moliyaviy ma'lumot
          if (profile != null) ...[
            _sectionTitle('MOLIYAVIY MA\'LUMOTLAR', fontBold),
            _table([
              ['Oylik daromad', AppFormatters.currency(profile.monthlyIncome)],
              ['Oylik xarajat', AppFormatters.currency(profile.monthlyExpenses)],
              ['Mavjud qarz', AppFormatters.currency(profile.existingDebt)],
              ['Qarz/daromad nisbati', profile.debtToIncomeRatio.toStringAsFixed(2)],
              ['Jamg\'arma', AppFormatters.currency(profile.savings)],
              ['Ko\'chmas mulk', profile.hasProperty ? 'Ha' : 'Yo\'q'],
              ['Avtomobil', profile.hasCar ? 'Ha' : 'Yo\'q'],
            ], font, fontBold),
            pw.SizedBox(height: 12),
          ],

          // Kredit parametrlari
          if (application != null) ...[
            _sectionTitle('KREDIT PARAMETRLARI', fontBold),
            _table([
              ['Kredit summasi', AppFormatters.currency(application.amount)],
              ['Muddat', '${application.termMonths} oy'],
              ['Maqsad', application.purpose.replaceAll('_', ' ')],
              ['Foiz stavkasi', '${application.interestRate}%'],
            ], font, fontBold),
            pw.SizedBox(height: 12),
          ],

          // ML natijalar
          _sectionTitle('BAHOLASH NATIJALARI', fontBold),
          _table([
            ['Model', assessment.modelType.toUpperCase()],
            ['Risk ehtimoli', AppFormatters.percent(assessment.riskProbability)],
            ['Risk bali', '${assessment.riskScore} / 100'],
            ['Risk kategoriyasi', _categoryLabel(assessment.riskCategory)],
            ['Ishonch darajasi', AppFormatters.percent(assessment.confidence)],
          ], font, fontBold),
          pw.SizedBox(height: 12),

          // Omillar
          if (assessment.factors.isNotEmpty) ...[
            _sectionTitle("QA'RORGA TA'SIR ETGAN OMILLAR", fontBold),
            pw.Table(
              border: pw.TableBorder.all(color: PdfColors.grey300, width: 0.5),
              children: [
                pw.TableRow(
                  decoration: const pw.BoxDecoration(color: PdfColors.grey100),
                  children: ['Omil', 'Qiymat', "Ta'sir", "Yo'nalish"]
                      .map((h) => _cell(h, fontBold, isHeader: true))
                      .toList(),
                ),
                ...assessment.factors.map((f) => pw.TableRow(
                  children: [
                    _cell(f.factorName.replaceAll('_', ' '), font),
                    _cell(f.factorValue.toStringAsFixed(2), font),
                    _cell('${(f.impactWeight * 100).toStringAsFixed(1)}%', font),
                    _cell(f.direction == '+' ? 'Xavf oshiradi' : 'Xavf kamaytiradi', font),
                  ],
                )),
              ],
            ),
            pw.SizedBox(height: 12),
          ],

          // Tavsiyalar
          if (assessment.recommendations.isNotEmpty) ...[
            _sectionTitle('TAVSIYALAR VA CHORALAR', fontBold),
            ...assessment.recommendations.map((r) => pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 8),
              child: pw.Row(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Container(
                    width: 20,
                    height: 20,
                    decoration: pw.BoxDecoration(
                      color: PdfColors.orange100,
                      shape: pw.BoxShape.circle,
                    ),
                    child: pw.Center(
                      child: pw.Text(
                        '${r.priority}',
                        style: pw.TextStyle(font: fontBold, fontSize: 10, color: PdfColors.orange800),
                      ),
                    ),
                  ),
                  pw.SizedBox(width: 8),
                  pw.Expanded(
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(r.recommendationText, style: pw.TextStyle(font: fontBold, fontSize: 11)),
                        pw.Text(r.mitigationMeasure, style: pw.TextStyle(font: font, fontSize: 10, color: PdfColors.grey700)),
                      ],
                    ),
                  ),
                ],
              ),
            )),
            pw.SizedBox(height: 12),
          ],

          // Footer
          pw.Divider(),
          pw.SizedBox(height: 8),
          pw.Text(
            'Bu hisobot Kredit Baholash tizimi tomonidan avtomatik ravishda yaratilgan. '
            'Machine Learning modeli (RF, SVM, NN Ensemble) asosida baholangan.',
            style: pw.TextStyle(font: font, fontSize: 9, color: PdfColors.grey600),
          ),
        ],
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
      name: 'kredit_baholash_${assessment.applicationId}.pdf',
    );
  }

  static pw.Widget _sectionTitle(String title, pw.Font fontBold) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 6),
      child: pw.Text(
        title,
        style: pw.TextStyle(font: fontBold, fontSize: 12, color: PdfColor.fromHex('#2563EB')),
      ),
    );
  }

  static pw.Widget _table(
    List<List<String>> rows,
    pw.Font font,
    pw.Font fontBold,
  ) {
    return pw.Table(
      border: pw.TableBorder.all(color: PdfColors.grey300, width: 0.5),
      columnWidths: const {
        0: pw.FixedColumnWidth(160),
        1: pw.FlexColumnWidth(),
      },
      children: rows.map((row) {
        return pw.TableRow(children: [
          _cell(row[0], fontBold, isHeader: true),
          _cell(row[1], font),
        ]);
      }).toList(),
    );
  }

  static pw.Widget _cell(
    String text,
    pw.Font font, {
    bool isHeader = false,
  }) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          font: font,
          fontSize: 10,
          color: isHeader ? PdfColors.grey800 : PdfColors.black,
        ),
      ),
    );
  }

  static String _categoryLabel(String category) => switch (category) {
    'low' => 'Past risk',
    'high' => 'Yuqori risk',
    _ => "O'rtacha risk",
  };
}
