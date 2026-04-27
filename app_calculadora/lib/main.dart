import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora SENAI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const CalculadoraPage(),
    );
  }
}

class CalculadoraPage extends StatefulWidget {
  const CalculadoraPage({super.key});

  @override
  State<CalculadoraPage> createState() => _CalculadoraPageState();
}

class _CalculadoraPageState extends State<CalculadoraPage> {
  String _display = '0';
  double _primeiroValor = 0;
  double _segundoValor = 0;
  String _operacao = '';
  bool _novoNumero = true;
  bool _aguardandoOperacao = false;
  
  void _adicionarNumero(String numero) {
    setState(() {
      if (_novoNumero) {
        _display = numero;
        _novoNumero = false;
        _aguardandoOperacao = false;
      } else {
        if (_display.length < 12) {
          _display = _display + numero;
        }
      }
    });
  }
  
  void _adicionarPonto() {
    setState(() {
      if (_novoNumero) {
        _display = '0.';
        _novoNumero = false;
        _aguardandoOperacao = false;
      } else if (!_display.contains('.')) {
        _display = _display + '.';
      }
    });
  }
  
  void _definirOperacao(String op) {
    setState(() {
      if (_aguardandoOperacao && _operacao.isNotEmpty) {
        _calcular();
      }
      _primeiroValor = double.parse(_display);
      _operacao = op;
      _novoNumero = true;
      _aguardandoOperacao = true;
    });
  }
  
  void _calcular() {
    if (_operacao.isEmpty) return;
    
    setState(() {
      _segundoValor = double.parse(_display);
      double resultado = 0;
      
      switch (_operacao) {
        case '+':
          resultado = _primeiroValor + _segundoValor;
          break;
        case '-':
          resultado = _primeiroValor - _segundoValor;
          break;
        case '*':
          resultado = _primeiroValor * _segundoValor;
          break;
      }
      
      if (resultado == resultado.toInt()) {
        _display = resultado.toInt().toString();
      } else {
        _display = resultado.toStringAsFixed(8).replaceAll(RegExp(r'0+$'), '').replaceAll(RegExp(r'\.$'), '');
      }
      
      _operacao = '';
      _aguardandoOperacao = false;
      _novoNumero = true;
    });
  }
  
  void _limpar() {
    setState(() {
      _display = '0';
      _primeiroValor = 0;
      _segundoValor = 0;
      _operacao = '';
      _novoNumero = true;
      _aguardandoOperacao = false;
    });
  }
  
  void _limparUltimo() {
    setState(() {
      if (_display.length > 1) {
        _display = _display.substring(0, _display.length - 1);
      } else {
        _display = '0';
        _novoNumero = true;
      }
    });
  }
  
  String _formatarNumero(double numero) {
    if (numero == numero.toInt()) {
      return numero.toInt().toString();
    }
    String numStr = numero.toString();
    if (numStr.length > 15) {
      return numero.toStringAsFixed(8);
    }
    return numStr;
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Calculadora SENAI',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 4,
      ),
      body: Column(
        children: [
          // Display
          Container(
            color: Colors.grey[100],
            width: double.infinity,
            padding: const EdgeInsets.all(30),
            child: Text(
              _display,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontSize: 52,
                fontWeight: FontWeight.bold,
                fontFamily: 'monospace',
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Botões numéricos (0-9 e ponto)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                // Linha 1: 7 8 9
                Row(
                  children: [
                    _botaoNumero('7'),
                    const SizedBox(width: 12),
                    _botaoNumero('8'),
                    const SizedBox(width: 12),
                    _botaoNumero('9'),
                  ],
                ),
                const SizedBox(height: 12),
                
                // Linha 2: 4 5 6
                Row(
                  children: [
                    _botaoNumero('4'),
                    const SizedBox(width: 12),
                    _botaoNumero('5'),
                    const SizedBox(width: 12),
                    _botaoNumero('6'),
                  ],
                ),
                const SizedBox(height: 12),
                
                // Linha 3: 1 2 3
                Row(
                  children: [
                    _botaoNumero('1'),
                    const SizedBox(width: 12),
                    _botaoNumero('2'),
                    const SizedBox(width: 12),
                    _botaoNumero('3'),
                  ],
                ),
                const SizedBox(height: 12),
                
                // Linha 4: 0 . ⌫
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: _botaoNumero('0'),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _botaoNumero('.', isPonto: true),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _botaoOperacao('⌫', Colors.grey, _limparUltimo),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 20),
          
         
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: _botaoOperacao(
                    '+',
                    Colors.green,
                    () => _definirOperacao('+'),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: _botaoOperacao(
                    '-',
                    Colors.red,
                    () => _definirOperacao('-'),
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 20),
          
        
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: _botaoOperacao(
                    '*',
                    Colors.orange,
                    () => _definirOperacao('*'),
                  ),
                ),
                const SizedBox(width: 20), // Espaçamento com SizedBox
                Expanded(
                  child: _botaoOperacao(
                    'C',
                    Colors.grey,
                    _limpar,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Botão de igual (=)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: _botaoOperacao(
                    '=',
                    Colors.blue,
                    _calcular,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 20),
        ],
      ),
    );
  }
  
  // Botão para números
  Widget _botaoNumero(String texto, {bool isPonto = false}) {
    return Expanded(
      child: ElevatedButton(
        onPressed: () {
          if (isPonto) {
            _adicionarPonto();
          } else {
            _adicionarNumero(texto);
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Colors.grey[300]!, width: 1),
          ),
          textStyle: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
          elevation: 2,
        ),
        child: Text(texto),
      ),
    );
  }
  
  // Botão para operações
  Widget _botaoOperacao(String texto, Color cor, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: cor,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
        elevation: 4,
        minimumSize: const Size(double.infinity, 60),
      ),
      child: Text(texto),
    );
  }
}