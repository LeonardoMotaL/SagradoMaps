import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'dart:math';

class Placa extends StatefulWidget {
  late String blocoAtual = '';
  late int selectedFloor;

  Placa({super.key, required this.blocoAtual, required this.selectedFloor});

  @override
  _PlacaState createState() => _PlacaState();
}

class _PlacaState extends State<Placa> {
  String _magnetometerData = 'No data';
  double _rotationAngle = 0.0;

  @override
  void initState() {
    super.initState();
    _initMagnetometer();
  }

  void _initMagnetometer() {
    magnetometerEvents.listen(
          (MagnetometerEvent event) {
        setState(() {
          _magnetometerData =
          'x: ${event.x.toStringAsFixed(2)}, y: ${event.y.toStringAsFixed(
              2)}, z: ${event.z.toStringAsFixed(2)}';
          _updateRotationAngle(event.x, event.y);
        });
      },
      onError: (error) {
      },
      cancelOnError: true,
    );
  }

  void _updateRotationAngle(double x, double y) {
    double angle = atan2(x, y);
    setState(() {
      _rotationAngle = angle;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Direção das salas'),
        backgroundColor: Colors.red,
      ),
      backgroundColor: Colors.deepOrangeAccent,
      body: Center(
        child: SingleChildScrollView(
            child: _buildContentForBloco(widget.blocoAtual, widget.selectedFloor)
        ),
      ),
    );
  }

  Widget _buildContentForBloco(String bloco, int selectedFloor) {
    switch (bloco) {
      case 'Blocos C, D e E':
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Bloco',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20.0,
              ),
            ),
            const Text(
              'CDE',
              style: TextStyle(
                color: Colors.black,
                fontSize: 40.0,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/setae.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
                const SizedBox(width: 2.0),
                const Text(
                  'ALA PAR',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24.0,
                  ),
                ),
                const Spacer(),
                const Text(
                  'ALA ÍMPAR',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24.0,
                  ),
                ),
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/seta.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/setac.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
                const SizedBox(width: 2.0),
                const Flexible(
                  child: Text(
                    'C104 - Lab de Praticas Musicais',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                const Spacer(),
                const Flexible(
                  child: Text(
                    'Salas - C101 a C129',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/seta.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                const SizedBox(width: 50.0),
                const Flexible(
                  child: Text(
                    'C106 - Lab de Praticas Teatrais',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                const Spacer(),
                const Flexible(
                  child: Text(
                    'Salas - D101 a D125',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/seta.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/setae.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
                const SizedBox(width: 2.0),
                const Flexible(
                  child: Text(
                    'E102 a E104 - Lab de Metodologias Ativas',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                const Spacer(),
                const Flexible(
                  child: Text(
                    'Salas e Lab - E101 a E111',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/seta.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
          ],
        );
      case 'Blocos F e G':
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Bloco',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20.0,
              ),
            ),
            const Text(
              'FG',
              style: TextStyle(
                color: Colors.black,
                fontSize: 40.0,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/setae.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
                const SizedBox(width: 2.0),
                const Text(
                  'ALA PAR',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24.0,
                  ),
                ),
                const Spacer(),
                const Text(
                  'ALA ÍMPAR',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24.0,
                  ),
                ),
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/seta.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/setac.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
                const SizedBox(width: 2.0),
                const Flexible(
                  child: Text(
                    'F102 a F108 - Salas e Lab de informática',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                const Spacer(),
                const Flexible(
                  child: Text(
                    'F101 a F113 - Salas e Lab de informática',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/setac.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/setae.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
                const SizedBox(width: 2.0),
                const Flexible(
                  child: Text(
                    'G102 a G108 - Salas',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                const Spacer(),
                const Flexible(
                  child: Text(
                    'G101 a G113 - Salas',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/seta.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
          ],
        );
      case 'Bloco O':
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Rampa do Bloco',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20.0,
              ),
            ),
            const Text(
              'O',
              style: TextStyle(
                color: Colors.black,
                fontSize: 40.0,
              ),
            ),

            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/setaipec.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
                const SizedBox(width: 2.0),
                const Flexible(
                  child: Text(
                    'Salas - O112 a O122',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                const Spacer(),
                const Flexible(
                  child: Text(
                    'Salas - O102 a O110',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/setaipdc.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/setae.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
                const SizedBox(width: 2.0),
                const Flexible(
                  child: Text(
                    'Auditório O004',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                const Spacer(),
                const Flexible(
                  child: Text(
                    'Auditório O002',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/seta.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/setae.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
                const SizedBox(width: 2.0),
                const Flexible(
                  child: Text(
                    'Sanitários',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                const Spacer(),
                const Flexible(
                  child: Text(
                    'Sanitários',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/seta.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
          ],
        );
      case 'Bloco J':
        String andar;
        String L1e;
        String L2e;
        String L3e;
        String L4e;
        String L1d;
        String L2d;
        String L3d;
        String L4d;

        switch (selectedFloor) {
          case 0:
            andar = 'Térreo';
            L1e = 'Restaurante';
            L2e = 'Lanchonete';
            L3e = 'Laboratórios';
            L4e = 'Salas de Aula';
            L1d = 'Lab. de Gastronomia';
            L2d = 'Sanitários';
            L3d = 'Auditórios';
            L4d = 'Nucleo de Produção Multimídia';
            break;
          case 1:
            andar = 'Primeiro Andar';
            L1e = 'Auditório João Paulo II';
            L2e = 'Auditório Clélia Merloni';
            L3e = '';
            L4e = '';
            L1d = 'Salas e Labs. - J101 a J115';
            L2d = '';
            L3d = '';
            L4d = '';
            break;
          case 2:
            andar = 'Segundo Andar';
            L1e = 'Salas - J202 a J222';
            L2e = 'J208 - Sala dos Professores';
            L3e = 'Sanitários';
            L4e = '';
            L1d = 'Salas - J201 a J219';
            L2d = 'Sanitários';
            L3d = '';
            L4d = '';
            break;
          case 3:
            andar = 'Terceiro Andar';
            L1e = 'Salas - J302 a J316';
            L2e = 'Nucleo de Produção Multimídia';
            L3e = 'Sanitários';
            L4e = '';
            L1d = 'Salas e Labs. - J301 a J317';
            L2d = 'Sanitários';
            L3d = '';
            L4d = '';
            break;
          default:
            andar = 'Andar desconhecido';
            L1e = '';
            L2e = '';
            L3e = '';
            L4e = '';
            L1d = '';
            L2d = '';
            L3d = '';
            L4d = '';
        }
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Bloco',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20.0,
              ),
            ),
            const Text(
              'J',
              style: TextStyle(
                color: Colors.black,
                fontSize: 40.0,
              ),
            ),
            Text(
              andar,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 20.0,
              ),
            ),

            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/setae.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
                const SizedBox(width: 2.0),
                Flexible(
                  child: Text(
                    L1e,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                const Spacer(),
                Flexible(
                  child: Text(
                    L1d,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/seta.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/setae.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
                const SizedBox(width: 2.0),
                Flexible(
                  child: Text(
                    L2e,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                const Spacer(),
                Flexible(
                  child: Text(
                    L2d,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/seta.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/setae.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
                const SizedBox(width: 2.0),
                Flexible(
                  child: Text(
                    L3e,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                const Spacer(),
                Flexible(
                  child: Text(
                    L3d,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/setaipdc.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/setaipec.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
                const SizedBox(width: 2.0),
                Flexible(
                  child: Text(
                    L4e,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                const Spacer(),
                Flexible(
                  child: Text(
                    L4d,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/setaipdc.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
              ],
            ),
          ],
        );

      case 'Bloco L':
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Bloco:',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20.0,
              ),
            ),
            const Text(
              'L',
              style: TextStyle(
                color: Colors.black,
                fontSize: 40.0,
              ),
            ),
            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/setae.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
                const SizedBox(width: 2.0),
                const Flexible(
                  child: Text(
                    'Salas - L008 a L014',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                const Spacer(),
                const Flexible(
                  child: Text(
                    'Salas - L002 a L006',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/seta.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                const Flexible(
                  child: Text(
                    'Sanitários',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/seta.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20.0),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                const Flexible(
                  child: Text(
                    'Elevador',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18.0,
                    ),
                  ),
                ),
                Transform.rotate(
                  angle: _rotationAngle ?? 0,
                  child: Image.asset(
                    'images/seta.png',
                    width: 50.0,
                    height: 50.0,
                  ),
                ),
              ],
            ),
          ],
        );

      default:
        return const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Nenhum bloco identificado',
              style: TextStyle(
                color: Colors.black,
                fontSize: 20.0,
              ),
            ),

            Flexible(
              child: Text(
                'Para exibir as direções das salas de um bloco você deve selecionar uma rota',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 16.0,
                ),
              ),),
          ],
        );
    }
  }
}
