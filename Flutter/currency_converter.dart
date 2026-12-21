import 'package:material_ui/material_ui.dart';

class CurrencyConverterPage extends StatefulWidget {
  const CurrencyConverterPage({super.key});

  @override
  State<CurrencyConverterPage> createState() {
    return _CurrencyConverterPageState();
  }
}

class _CurrencyConverterPageState extends State<CurrencyConverterPage> {
  final TextEditingController controller = TextEditingController();

  double result = 0;
  final double exchangeRate = 85.00;

  void convertCurrency() {
    final double? amount = double.tryParse(controller.text.trim());

    if (amount == null || !amount.isFinite || amount < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid amount'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      result = amount * exchangeRate;
    });

    FocusScope.of(context).unfocus();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const backgroundColor = Color(0xFF0F111A);
    const cardColor = Color(0xFF1B1E2C);
    const primaryColor = Color(0xFF8B75FF);
    const secondaryText = Color(0xFFA3A8BC);

    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide.none,
    );

    return Scaffold(
      backgroundColor: backgroundColor,

      // App Bar
      appBar: AppBar(
        backgroundColor: backgroundColor,
        centerTitle: true,
        title: const Text(
          'Currency Converter',
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,

              children: [
                // Currency Icon
                const CircleAvatar(
                  radius: 40,
                  backgroundColor: Color(0xFF292442),
                  child: Icon(
                    Icons.currency_exchange_rounded,
                    size: 40,
                    color: primaryColor,
                  ),
                ),

                const SizedBox(height: 30),

                // Result Label
                const Text(
                  'Converted Amount',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: secondaryText, fontSize: 16),
                ),

                const SizedBox(height: 12),

                // Converted Amount
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    '₹ ${result.toStringAsFixed(2)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 54,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Exchange Rate
                Text(
                  '1 USD = ₹${exchangeRate.toStringAsFixed(2)}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: primaryColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 40),

                // Currency Card
                Container(
                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.white10),
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      // Currency Selection
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          Text(
                            '🇺🇸 USD',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Icon(
                            Icons.arrow_forward_rounded,
                            color: primaryColor,
                            size: 28,
                          ),

                          Text(
                            '🇮🇳 INR',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      const Divider(color: Colors.white12),

                      const SizedBox(height: 20),

                      // Input Label
                      const Text(
                        'Enter amount',
                        style: TextStyle(
                          color: secondaryText,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Input Field
                      TextField(
                        controller: controller,

                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),

                        cursorColor: primaryColor,

                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),

                        decoration: InputDecoration(
                          hintText: '0.00',

                          hintStyle: const TextStyle(color: Colors.white38),

                          prefixIcon: const Icon(
                            Icons.attach_money_rounded,
                            color: primaryColor,
                            size: 28,
                          ),

                          suffixIcon: IconButton(
                            onPressed: () {
                              controller.clear();

                              setState(() {
                                result = 0;
                              });
                            },
                            icon: const Icon(
                              Icons.close_rounded,
                              color: secondaryText,
                            ),
                          ),

                          filled: true,
                          fillColor: backgroundColor,

                          enabledBorder: border,

                          focusedBorder: border.copyWith(
                            borderSide: const BorderSide(
                              color: primaryColor,
                              width: 2,
                            ),
                          ),

                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 20,
                            horizontal: 16,
                          ),
                        ),

                        onSubmitted: (_) => convertCurrency(),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Convert Button
                ElevatedButton.icon(
                  onPressed: convertCurrency,

                  icon: const Icon(Icons.currency_exchange_rounded),

                  label: const Text(
                    'Convert Currency',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 60),
                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  'Using a fixed example exchange rate',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: secondaryText, fontSize: 13),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
