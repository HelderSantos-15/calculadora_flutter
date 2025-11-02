import 'dart:math';

class Memoria {
  static const operacoes = ['%', '/', '*', '-', '+', '=', '^', '!'];
  final List<dynamic> _buffer = [0.0, '', 0.0];
  bool _ehPrimeiroNumero = true;
  bool _limparVisor = false;
  String _valor = '0';
  String _ultimoComando = '';

  String get valorNoVisor {
    if (_buffer[1] == '') {
      return _formataNumero(_buffer.first as double);
    } else if (operacoes.contains(_ultimoComando)) {
      return [
        _formataNumero(_buffer[0] as double),
        _buffer[1] as String,
      ].join(' ');
    } else {
      return [
        _formataNumero(_buffer[0] as double),
        _buffer[1] as String,
        _formataNumero(_buffer[2] as double),
      ].join(' ');
    }
  }

  void tratarDigito(String comando) {
    if (_estaSubstituindoOperacao(comando)) {
      _buffer[1] = comando;
      _ultimoComando = comando;
      return;
    }

    if (comando == 'C') {
      _limpar();
    } else if (operacoes.contains(comando)) {
      _setOperacao(comando);
    } else {
      _adicionarDigito(comando);
    }
    _ultimoComando = comando;
  }

  bool _estaSubstituindoOperacao(String comando) {
    return operacoes.contains(_ultimoComando) &&
        operacoes.contains(comando) &&
        _ultimoComando != '=' &&
        comando != '=';
  }

  void _limpar() {
    _valor = '0';
    _buffer.setAll(0, [0.0, '', 0.0]);
    _limparVisor = false;
    _ehPrimeiroNumero = true;
    _ultimoComando = '';
  }

  void _setOperacao(String novaOperacao) {
    final bool ehSinalDeIgual = novaOperacao == '=';

    if (_ehPrimeiroNumero) {
      if (!ehSinalDeIgual && novaOperacao != '!') {
        _ehPrimeiroNumero = false;
        _buffer[1] = novaOperacao;
      }
      _limparVisor = true;

      if (novaOperacao == '!') {
        _buffer[0] = _fatorial(_buffer[0] as double);
        _valor = _formataNumero(_buffer[0] as double);
      }
    } else {
      if (novaOperacao == '!') {
        _buffer[2] = _fatorial(_buffer[2] as double);
      } else {
        _buffer[0] = _computa();
        _buffer[1] = ehSinalDeIgual ? '' : novaOperacao;
        _buffer[2] = 0.0;
        _valor = _formataNumero(_buffer[0] as double);
        _ehPrimeiroNumero = ehSinalDeIgual;
        _limparVisor = !ehSinalDeIgual;
      }
    }
  }

  double _computa() {
    final double primeiroNumero = _buffer[0] as double;
    final double segundoNumero = _buffer[2] as double;

    switch (_buffer[1]) {
      case '%':
        return primeiroNumero % segundoNumero;
      case '/':
        return primeiroNumero / segundoNumero;
      case '*':
        return primeiroNumero * segundoNumero;
      case '-':
        return primeiroNumero - segundoNumero;
      case '+':
        return primeiroNumero + segundoNumero;
      case '^':
        return pow(primeiroNumero, segundoNumero).toDouble();
      default:
        return primeiroNumero;
    }
  }

  void _adicionarDigito(String digito) {
    final bool ehPonto = digito == '.';
    final bool deveLimparValor = (_valor == '0' && !ehPonto) || _limparVisor;

    if (ehPonto && _valor.contains('.') && !deveLimparValor) {
      return;
    }

    final String valorVazio = ehPonto ? '0' : '';
    final String valorAtual = deveLimparValor ? valorVazio : _valor;
    _valor = valorAtual + digito;
    _limparVisor = false;
    _buffer[_ehPrimeiroNumero ? 0 : 2] = double.tryParse(_valor) ?? 0.0;
  }

  double _fatorial(double n) {
    if (n <= 1) return 1;
    return n * _fatorial(n - 1);
  }

  String _formataNumero(double n) {
    final texto = n.toString();
    return texto.endsWith('.0') ? texto.split('.').first : texto;
  }
}
