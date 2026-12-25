import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class CurrencyConverterPage extends StatefulWidget {
  const CurrencyConverterPage({super.key});

  @override
  State<CurrencyConverterPage> createState() => _CurrencyConverterPageState();
}

class _CurrencyConverterPageState extends State<CurrencyConverterPage> {
  static const double _inrPerUsd = 85.0;
  static const Color _teal = Color(0xFF006B60);
  static const Color _ink = Color(0xFF172C29);

  final _amountController = TextEditingController();

  bool _usdToInr = true;
  double? _result;
  String? _error;

  String get _from => _usdToInr ? 'USD' : 'INR';
  String get _to => _usdToInr ? 'INR' : 'USD';
  String get _fromSymbol => _usdToInr ? '\$' : '₹';
  String get _toSymbol => _usdToInr ? '₹' : '\$';

  void _convert() {
    final amount = double.tryParse(_amountController.text.trim());

    if (amount == null || !amount.isFinite || amount < 0) {
      setState(() {
        _error = 'Enter a valid amount, such as 10 or 10.50.';
        _result = null;
      });
      return;
    }

    final converted = _usdToInr ? amount * _inrPerUsd : amount / _inrPerUsd;
    if (!converted.isFinite) {
      setState(() {
        _error = 'This amount is too large. Enter a smaller amount.';
        _result = null;
      });
      return;
    }

    FocusScope.of(context).unfocus();
    setState(() {
      _error = null;
      _result = converted;
    });
  }

  void _swapCurrencies() {
    setState(() {
      // Carry the converted amount into the reverse conversion.
      final previousResult = _result;
      if (previousResult != null) {
        final text = previousResult.toStringAsFixed(2);
        _amountController.value = TextEditingValue(
          text: text,
          selection: TextSelection.collapsed(offset: text.length),
        );
      }

      _usdToInr = !_usdToInr;
      _result = null;
      _error = null;
    });
  }

  void _onAmountChanged(String _) {
    if (_result == null && _error == null) return;

    setState(() {
      _result = null;
      _error = null;
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F7F6),
        foregroundColor: _ink,
        title: const Text('Currency converter'),
        centerTitle: false,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 720;
            final padding = wide ? 32.0 : 16.0;

            return SingleChildScrollView(
              padding: EdgeInsets.all(padding),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 960),
                  child: wide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _buildResultCard()),
                            const SizedBox(width: 20),
                            Expanded(child: _buildForm()),
                          ],
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildResultCard(),
                            const SizedBox(height: 16),
                            _buildForm(),
                          ],
                        ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildResultCard() {
    final result = _result;
    final display = result == null
        ? '—'
        : '$_toSymbol${result.toStringAsFixed(2)}';

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF103F39),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Converted amount · $_to',
            style: const TextStyle(color: Color(0xFFC3E5DC), fontSize: 16),
          ),
          const SizedBox(height: 16),
          Semantics(
            liveRegion: true,
            label: result == null
                ? 'Awaiting conversion'
                : 'Converted amount: $display $_to',
            excludeSemantics: true,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                display,
                maxLines: 1,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 48,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const Divider(color: Color(0xFF497069)),
          const SizedBox(height: 8),
          const Text(
            'Practice rate · 1 USD = ₹85.00',
            style: TextStyle(color: Color(0xFFE1F1ED)),
          ),
        ],
      ),
    );
  }

  Widget _buildForm() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFD9E4E0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '$_from → $_to',
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              IconButton(
                onPressed: _swapCurrencies,
                tooltip: 'Swap to $_to → $_from',
                color: _teal,
                icon: const Icon(Icons.swap_horiz_rounded),
              ),
            ],
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _amountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: TextInputAction.done,
            inputFormatters: [
              TextInputFormatter.withFunction((oldValue, newValue) {
                final valid = RegExp(r'^\d*\.?\d{0,2}$');
                return valid.hasMatch(newValue.text) ? newValue : oldValue;
              }),
            ],
            onChanged: _onAmountChanged,
            onSubmitted: (_) => _convert(),
            style: const TextStyle(color: _ink, fontSize: 20),
            decoration: InputDecoration(
              labelText: 'Amount in $_from',
              hintText: '0.00',
              prefixText: '$_fromSymbol ',
              errorText: _error,
              errorMaxLines: 2,
              filled: true,
              fillColor: const Color(0xFFF6F9F8),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: _convert,
            style: FilledButton.styleFrom(
              backgroundColor: _teal,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Text('Convert to $_to'),
          ),
        ],
      ),
    );
  }
}
