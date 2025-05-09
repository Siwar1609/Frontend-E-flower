import 'package:flowerapp/constants.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/services.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({Key? key}) : super(key: key);

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {

  int selectedMethodIndex = 0;
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _cardNameController = TextEditingController();
  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();

  final List<Map<String, dynamic>> paymentMethods = [
    {
      'icon': Icons.credit_card,
      'title': 'Carte bancaire',
      'subtitle': 'Paiement sécurisé par carte',
      'type': 'card'
    },
    {
      'icon': Icons.money,
      'title': 'Paiement à la livraison',
      'subtitle': 'Payer lorsque vous recevez votre commande',
      'type': 'cash'
    },
    {
      'icon': Icons.account_balance_wallet,
      'title': 'Porte-monnaie électronique',
      'subtitle': 'Solde disponible: 0.00 DT',
      'type': 'wallet'
    },
  ];

  @override
  void dispose() {
    _addressController.dispose();
    _phoneController.dispose();
    _cardNumberController.dispose();
    _cardNameController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  void _showPaymentForm() {
    final method = paymentMethods[selectedMethodIndex];
    
    if (method['type'] == 'cash') {
      _showCashOnDeliveryForm();
    } else if (method['type'] == 'card') {
      _showCardPaymentForm();
    } else {
      _showWalletPaymentForm();
    }
  }

  void _showCashOnDeliveryForm() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Informations de livraison', style: GoogleFonts.poppins()),
          content: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: _addressController,
                    decoration: InputDecoration(
                      labelText: 'Adresse complète',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Veuillez entrer votre adresse';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _phoneController,
                    decoration: InputDecoration(
                      labelText: 'Numéro de téléphone',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Veuillez entrer votre numéro';
                      }
                      if (value.length < 8) {
                        return 'Numéro invalide';
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Annuler', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Navigator.of(context).pop();
                  _showSuccessMessage();
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: kDarkGreenColor),
              child: Text('Confirmer',style: TextStyle(color: Colors.white),),
            ),
          ],
        );
      },
    );
  }

  void _showCardPaymentForm() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Paiement par carte', style: GoogleFonts.poppins()),
          content: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: _cardNumberController,
                    decoration: InputDecoration(
                      labelText: 'Numéro de carte',
                      border: OutlineInputBorder(),
                      hintText: '1234 5678 9012 3456',
                    ),
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(16),
                      CardNumberFormatter(),
                    ],
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Veuillez entrer le numéro de carte';
                      }
                      if (value.replaceAll(' ', '').length != 16) {
                        return 'Numéro de carte invalide';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    controller: _cardNameController,
                    decoration: InputDecoration(
                      labelText: 'Nom sur la carte',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Veuillez entrer le nom';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _expiryController,
                          decoration: InputDecoration(
                            labelText: 'Expiration (MM/AA)',
                            border: OutlineInputBorder(),
                            hintText: 'MM/AA',
                          ),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(4),
                            CardExpiryFormatter(),
                          ],
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Veuillez entrer la date';
                            }
                            if (value.length != 5) {
                              return 'Format invalide';
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: TextFormField(
                          controller: _cvvController,
                          decoration: InputDecoration(
                            labelText: 'CVV',
                            border: OutlineInputBorder(),
                          ),
                          keyboardType: TextInputType.number,
                          obscureText: true,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(3),
                          ],
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Veuillez entrer le CVV';
                            }
                            if (value.length != 3) {
                              return 'CVV invalide';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Annuler', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  Navigator.of(context).pop();
                  _showSuccessMessage();
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: kDarkGreenColor),
              child: Text('Confirmer',style: TextStyle(color: Colors.white),),
            ),
          ],
        );
      },
    );
  }

  void _showWalletPaymentForm() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Porte-monnaie électronique', style: GoogleFonts.poppins()),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.warning_amber, size: 50, color: Colors.amber),
              SizedBox(height: 16),
              Text(
                'Votre solde actuel est insuffisant pour ce paiement.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(),
              ),
              SizedBox(height: 8),
              Text(
                'Veuillez recharger votre porte-monnaie ou choisir un autre moyen de paiement.',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(color: Colors.grey),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.pop(context);
              },
              child: Text('OK', style: TextStyle(color: kDarkGreenColor)),
            ),
          ],
        );
      },
    );
  }

  void _showSuccessMessage() {
    final method = paymentMethods[selectedMethodIndex];
    String message = '';

    if (method['type'] == 'cash') {
      message = 'Vos informations de livraison ont été enregistrées avec succès, Votre Commande est en cours de traitement';
    } else if (method['type'] == 'card') {
      message = 'Votre paiement a été traité avec succès.';
    } else {
      message = 'Opération effectuée avec succès.';
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Succès', style: GoogleFonts.poppins()),
          content: Text(message, style: GoogleFonts.poppins()),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.pop(context);
              },
              child: Text(
                'OK',
                style: TextStyle(color: kDarkGreenColor),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Paiement',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            color: kDarkGreenColor,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: kDarkGreenColor),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choisissez votre mode de paiement',
              style: GoogleFonts.poppins(fontSize: 16),
            ),
            const SizedBox(height: 20),
            ...List.generate(paymentMethods.length, (index) {
              return _buildPaymentMethod(
                icon: paymentMethods[index]['icon'],
                title: paymentMethods[index]['title'],
                subtitle: paymentMethods[index]['subtitle'],
                isSelected: selectedMethodIndex == index,
                onTap: () {
                  setState(() {
                    selectedMethodIndex = index;
                  });
                },
              );
            }),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _showPaymentForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: kDarkGreenColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Confirmer le paiement',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethod({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: isSelected ? kDarkGreenColor : Colors.grey.shade200,
          width: 1,
        ),
      ),
      child: ListTile(
        leading: Icon(icon, color: kDarkGreenColor),
        title: Text(title, style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
        subtitle: Text(subtitle, style: TextStyle(color: Colors.grey[600])),
        trailing: isSelected ? Icon(Icons.check_circle, color: kDarkGreenColor) : null,
        onTap: onTap,
      ),
    );
  }
}

class CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var text = newValue.text.replaceAll(' ', '');
    
    if (text.length > 16) {
      text = text.substring(0, 16);
    }

    var formatted = '';
    for (int i = 0; i < text.length; i++) {
      if (i > 0 && i % 4 == 0) {
        formatted += ' ';
      }
      formatted += text[i];
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

class CardExpiryFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var text = newValue.text.replaceAll('/', '');
    
    if (text.length > 4) {
      text = text.substring(0, 4);
    }

    var formatted = '';
    for (int i = 0; i < text.length; i++) {
      if (i == 2) {
        formatted += '/';
      }
      formatted += text[i];
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}