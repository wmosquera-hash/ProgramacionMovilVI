import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../providers/cart_provider.dart';

class TicketService {
  static Future<Uint8List> generateTicket({
    required String customerName,
    required String paymentMethod,
    required List<CartItem> items,
    required double total,
    required String ticketNumber,
    required DateTime date,
  }) async {
    final pdf = pw.Document();

    final dateText =
        '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';

    final timeText =
        '${date.hour.toString().padLeft(2, '0')}:'
        '${date.minute.toString().padLeft(2, '0')}';

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a5,
        margin: const pw.EdgeInsets.all(20),
        build: (context) => [
          pw.Center(
            child: pw.Text(
              'VIRTUOSA',
              style: pw.TextStyle(
                fontSize: 30,
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.amber800,
              ),
            ),
          ),
          pw.Center(
            child: pw.Text(
              'Elegancia en cada detalle',
              style: const pw.TextStyle(fontSize: 11),
            ),
          ),
          pw.SizedBox(height: 15),
          pw.Center(
            child: pw.Text(
              'TICKET DE PEDIDO',
              style: pw.TextStyle(
                fontSize: 18,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),
          pw.Center(
            child: pw.Text('N. $ticketNumber'),
          ),
          pw.Divider(),
          pw.Text('Fecha: $dateText'),
          pw.Text('Hora: $timeText'),
          pw.Text('Cliente: $customerName'),
          pw.SizedBox(height: 12),

          pw.TableHelper.fromTextArray(
            headers: [
              'Producto',
              'Cant.',
              'Precio',
              'Subtotal',
            ],
            data: items.map((item) {
              return [
                item.jewelry.name,
                item.quantity.toString(),
                '\$${item.jewelry.price.toStringAsFixed(2)}',
                '\$${item.subtotal.toStringAsFixed(2)}',
              ];
            }).toList(),
            headerStyle: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.white,
              fontSize: 10,
            ),
            headerDecoration: const pw.BoxDecoration(
              color: PdfColors.black,
            ),
            cellStyle: const pw.TextStyle(fontSize: 10),
            cellAlignment: pw.Alignment.centerLeft,
          ),

          pw.SizedBox(height: 15),
          pw.Divider(),

          pw.Row(
            mainAxisAlignment:
                pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Text(
                'TOTAL:',
                style: pw.TextStyle(
                  fontSize: 18,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.Text(
                '\$${total.toStringAsFixed(2)}',
                style: pw.TextStyle(
                  fontSize: 22,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.amber800,
                ),
              ),
            ],
          ),

          pw.SizedBox(height: 10),
          pw.Text('Método de pago: $paymentMethod'),
          pw.Text('Estado: Pendiente de pago y retiro'),

          pw.SizedBox(height: 20),

          pw.Center(
            child: pw.BarcodeWidget(
              barcode: pw.Barcode.code128(),
              data: ticketNumber,
              width: 200,
              height: 55,
            ),
          ),

          pw.SizedBox(height: 15),

          pw.Center(
            child: pw.Text(
              'Presente este ticket al retirar su mercadería.',
              textAlign: pw.TextAlign.center,
              style: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),

          pw.SizedBox(height: 10),

          pw.Center(
            child: pw.Text(
              '¡Gracias por elegir VIRTUOSA!',
              style: pw.TextStyle(
                fontWeight: pw.FontWeight.bold,
                color: PdfColors.amber800,
              ),
            ),
          ),

          pw.SizedBox(height: 10),

          pw.Center(
            child: pw.Text(
              'Comprobante interno. No sustituye una factura autorizada por el SRI.',
              textAlign: pw.TextAlign.center,
              style: const pw.TextStyle(fontSize: 8),
            ),
          ),
        ],
      ),
    );

    return pdf.save();
  }

  static Future<void> printTicket(
    Uint8List bytes,
    String ticketNumber,
  ) async {
    await Printing.layoutPdf(
      name: 'VIRTUOSA_$ticketNumber.pdf',
      onLayout: (format) async => bytes,
    );
  }

  static Future<void> shareTicket(
    Uint8List bytes,
    String ticketNumber,
  ) async {
    await Printing.sharePdf(
      bytes: bytes,
      filename: 'VIRTUOSA_$ticketNumber.pdf',
    );
  }
}
