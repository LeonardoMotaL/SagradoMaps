import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:geodesy/geodesy.dart';

class MyHomePage extends StatefulWidget {
  final bool showRoute;
  final LatLng destinationLocation;
  final VoidCallback updateRoute;
  final VoidCallback lanchonete1Btn;
  final VoidCallback lanchonete2Btn;
  final VoidCallback button5Function;
  final VoidCallback secretariaButtonFunction;
  final VoidCallback financeiroButtonFunction;
  final VoidCallback uatiButtonFunction;
  final VoidCallback lojaButtonFunction;
  final VoidCallback laboratorionutricaoButtonFunction;
  final VoidCallback laboratorioanatomiaButtonFunction;
  final VoidCallback sanitarioscdeButtonFunction;
  final VoidCallback labbiocienciasButtonFunction;
  final VoidCallback labquimicaButtonFunction;
  final VoidCallback labtecnologiafarmae007ButtonFunction;
  final VoidCallback labanalisemedicase007ButtonFunction;
  final VoidCallback anfiteatroe001ButtonFunction;
  final VoidCallback anfiteatroe002ButtonFunction;
  final VoidCallback salasmet1ButtonFunction;
  final VoidCallback areasexatasButtonFunction;
  final VoidCallback labinfoButtonFunction;
  final VoidCallback CapelaButtonFunction;
  final VoidCallback areasaudeButtonFunction;
  final VoidCallback centraleventosButtonFunction;
  final VoidCallback coordextensaoButtonFunction;
  final VoidCallback coordpedagogicaButtonFunction;
  final VoidCallback comunicacaoButtonFunction;
  final VoidCallback posgradButtonFunction;
  final VoidCallback pastoralButtonFunction;
  final VoidCallback restauranteuniverButtonFunction;
  final VoidCallback labgastroButtonFunction;
  final VoidCallback nuphisButtonFunction;
  final VoidCallback anfilButtonFunction;
  final VoidCallback labeng1ButtonFunction;
  final VoidCallback labeng2ButtonFunction;
  final VoidCallback quadraButtonFunction;
  final VoidCallback canteiroButtonFunction;
  final VoidCallback setorcomprasButtonFunction;
  final VoidCallback clinicaodontoButtonFunction;
  final VoidCallback laboperacoesButtonFunction;
  final VoidCallback anfiteatrooButtonFunction;
  final VoidCallback clinicapsiBtn;
  final VoidCallback rampaabBtn;
  final VoidCallback rampacdeBtn;
  final VoidCallback rampafgBtn;
  final VoidCallback rampajBtn;
  final VoidCallback rampakBtn;
  final VoidCallback meiolBtn;
  final VoidCallback rampaoBtn;
  final VoidCallback sanitariosoBtn;
  final VoidCallback enfermagemBtn;
  final VoidCallback viveabBtn;
  final VoidCallback vivecdeBtn;
  final VoidCallback vivefgBtn;
  final VoidCallback vivejBtn;
  final VoidCallback vivekBtn;
  final VoidCallback viveoBtn;
  final VoidCallback vivelBtn;
  final VoidCallback cantBtn;
  final VoidCallback sanitariosjBtn;

  MyHomePage({
    required this.showRoute,
    required this.destinationLocation,
    required this.updateRoute,
    required this.lanchonete1Btn,
    required this.lanchonete2Btn,
    required this.button5Function,
    required this.secretariaButtonFunction,
    required this.financeiroButtonFunction,
    required this.uatiButtonFunction,
    required this.lojaButtonFunction,
    required this.laboratorionutricaoButtonFunction,
    required this.laboratorioanatomiaButtonFunction,
    required this.sanitarioscdeButtonFunction,
    required this.labbiocienciasButtonFunction,
    required this.labquimicaButtonFunction,
    required this.labtecnologiafarmae007ButtonFunction,
    required this.labanalisemedicase007ButtonFunction,
    required this.anfiteatroe001ButtonFunction,
    required this.anfiteatroe002ButtonFunction,
    required this.salasmet1ButtonFunction,
    required this.areasexatasButtonFunction,
    required this.labinfoButtonFunction,
    required this.CapelaButtonFunction,
    required this.areasaudeButtonFunction,
    required this.centraleventosButtonFunction,
    required this.coordextensaoButtonFunction,
    required this.coordpedagogicaButtonFunction,
    required this.comunicacaoButtonFunction,
    required this.posgradButtonFunction,
    required this.pastoralButtonFunction,
    required this.restauranteuniverButtonFunction,
    required this.labgastroButtonFunction,
    required this.nuphisButtonFunction,
    required this.anfilButtonFunction,
    required this.labeng1ButtonFunction,
    required this.labeng2ButtonFunction,
    required this.quadraButtonFunction,
    required this.canteiroButtonFunction,
    required this.setorcomprasButtonFunction,
    required this.clinicaodontoButtonFunction,
    required this.laboperacoesButtonFunction,
    required this.anfiteatrooButtonFunction,
    required this.clinicapsiBtn,
    required this.rampaabBtn,
    required this.rampacdeBtn,
    required this.rampafgBtn,
    required this.rampajBtn,
    required this.rampakBtn,
    required this.meiolBtn,
    required this.rampaoBtn,
    required this.sanitariosoBtn,
    required this.enfermagemBtn,
    required this.viveabBtn,
    required this.vivecdeBtn,
    required this.vivefgBtn,
    required this.vivejBtn,
    required this.vivekBtn,
    required this.viveoBtn,
    required this.vivelBtn,
    required this.cantBtn,
    required this.sanitariosjBtn,
  });

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController searchController = TextEditingController();
  List<String> allLocations = [];
  List<String> filteredLocations = [];
  String _searchText = '';

  @override
  void initState() {
    super.initState();
    _initializeLocations();
    filteredLocations = allLocations;
    searchController.addListener(_filterLocations);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _initializeLocations() {
    blockOptions.forEach((block, floors) {
      floors.forEach((floor, locations) {
        allLocations.addAll(locations.map((location) => '$location ($floor, $block)'));
      });
    });
  }

  void _filterLocations() {
    setState(() {
      String query = searchController.text.toLowerCase();
      filteredLocations = allLocations.where((location) {
        return location.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    List<String> filteredBlocks = blockKeys.where((block) {
      return blockOptions[block]!.entries.any((entry) {
        return entry.value.any((option) =>
            option.toLowerCase().contains(_searchText.toLowerCase()));
      });
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: searchController,
          decoration: const InputDecoration(
            hintText: 'Pesquisar...',
            border: InputBorder.none,
            prefixIcon: Icon(Icons.search),
          ),
          onChanged: (text) {
            setState(() {
              _searchText = text;
            });
          },
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            ...blockKeys.map((block) {
              if (!filteredBlocks.contains(block)) {
                return const SizedBox.shrink();
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Bloco $block:', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  ...blockOptions[block]!.entries.where((entry) {
                    if (entry.key.toLowerCase().contains(_searchText.toLowerCase())) {
                      return true;
                    }
                    return entry.value.any((option) =>
                        option.toLowerCase().contains(_searchText.toLowerCase()));
                  }).map((entry) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(entry.key, style: const TextStyle(fontWeight: FontWeight.bold)),
                        ...entry.value.where((option) =>
                            option.toLowerCase().contains(_searchText.toLowerCase()))
                            .map((option) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: TextButton(
                              onPressed: () {
                                if (option.contains('Biblioteca')) {
                                  widget.button5Function();
                                } else if (option.contains('Secretaria Acadêmica')) {
                                  widget.secretariaButtonFunction();
                                } else if (option.contains('Financeiro')) {
                                  widget.financeiroButtonFunction();
                                } else if (option.contains('UATI')) {
                                  widget.uatiButtonFunction();
                                } else if (option.contains('Recursos Humanos')) {
                                  widget.financeiroButtonFunction();
                                } else if (option.contains('Pró Reitoria')) {
                                  widget.rampaabBtn();
                                } else if (option.contains('Lanchonete 1')) {
                                  widget.lanchonete1Btn();
                                } else if (option.contains('Lanchonete 2')) {
                                  widget.lanchonete2Btn();
                                } else if (option.contains('Loja UNISAGRADO STORE')) {
                                  widget.lojaButtonFunction();
                                } else if (option.contains('Laboratório de Nutrição')) {
                                  widget.laboratorionutricaoButtonFunction();
                                } else if (option.contains('Laboratório de Anatomia')) {
                                  widget.laboratorioanatomiaButtonFunction();
                                } else if (option.contains('Sanitários - Bloco C/D/E')) {
                                  widget.sanitarioscdeButtonFunction();
                                } else if (option.contains('Brinquedoteca')) {
                                  widget.rampacdeBtn();
                                } else if (option.contains('Laboratório de Biociências')) {
                                  widget.labbiocienciasButtonFunction();
                                } else if (option.contains('Laboratório de Química')) {
                                  widget.labquimicaButtonFunction();
                                } else if (option.contains('Laboratório de Tecnologia Farmacêutica - E007')) {
                                  widget.labtecnologiafarmae007ButtonFunction();
                                } else if (option.contains('Laboratório de Análise de Medicamentos - E007')) {
                                  widget.labanalisemedicase007ButtonFunction();
                                } else if (option.contains('Anfiteatro - E001')) {
                                  widget.anfiteatroe001ButtonFunction();
                                } else if (option.contains('Anfiteatro - E002')) {
                                  widget.anfiteatroe002ButtonFunction();
                                } else if (option.contains('Sala Metodologias Ativas 1')) {
                                  widget.salasmet1ButtonFunction();
                                } else if (option.contains('Área Exatas, Humanas e Sociais')) {
                                  widget.areasexatasButtonFunction();
                                } else if (option.contains('Laboratório de Informática')) {
                                  widget.labinfoButtonFunction();
                                } else if (option.contains('Capela')) {
                                  widget.CapelaButtonFunction();
                                } else if (option.contains('Área da Saúde')) {
                                  widget.areasaudeButtonFunction();
                                } else if (option.contains('Central de Eventos')) {
                                  widget.centraleventosButtonFunction();
                                } else if (option.contains('Coordenadoria de Extensão')) {
                                  widget.coordextensaoButtonFunction();
                                } else if (option.contains('Coordenadoria Pedagógica')) {
                                  widget.coordpedagogicaButtonFunction();
                                } else if (option.contains('Comunicação')) {
                                  widget.comunicacaoButtonFunction();
                                } else if (option.contains('Pós Graduação e Iniciação Científica')) {
                                  widget.posgradButtonFunction();
                                } else if (option.contains('Pastoral')) {
                                  widget.pastoralButtonFunction();
                                } else if (option.contains('Restaurante Universitário')) {
                                  widget.restauranteuniverButtonFunction();
                                } else if (option.contains('Lab. de Gastronomia')) {
                                  widget.labgastroButtonFunction();
                                } else if (option.contains('NUPHIS')) {
                                  widget.nuphisButtonFunction();
                                } else if (option.contains('Clínica de Psicologia')) {
                                  widget.clinicapsiBtn();
                                } else if (option.contains('Anfiteatro Bloco L')) {
                                  widget.anfilButtonFunction();
                                } else if (option.contains('Laboratórios Engenharias 1')) {
                                  widget.labeng1ButtonFunction();
                                } else if (option.contains('Laboratórios Engenharias 2')) {
                                  widget.labeng2ButtonFunction();
                                } else if (option.contains('Quadra Poliesportiva')) {
                                  widget.quadraButtonFunction();
                                } else if (option.contains('Canteiro Experimental / Área de Produção Vegetal')) {
                                  widget.cantBtn();
                                } else if (option.contains('Setor de Compras / Almoxarifado')) {
                                  widget.setorcomprasButtonFunction();
                                } else if (option.contains('Clínica de Odontologia')) {
                                  widget.clinicaodontoButtonFunction();
                                } else if (option.contains('Laboratório de Operações Unitárias')) {
                                  widget.laboperacoesButtonFunction();
                                } else if (option.contains('Anfiteatro Bloco O')) {
                                  widget.anfiteatrooButtonFunction();
                                } else if (option.contains('Reitoria')) {
                                  widget.rampaabBtn();
                                } else if (option.contains('Reitoria')) {
                                  widget.rampaabBtn();
                                } else if (option.contains('Salas de Aula C')) {
                                  widget.rampacdeBtn();
                                } else if (option.contains('Salas de Aula D')) {
                                  widget.rampacdeBtn();
                                } else if (option.contains('Salas de Aula E')) {
                                  widget.rampacdeBtn();
                                } else if (option.contains('Sala Metodologias Ativas 2')) {
                                  widget.rampacdeBtn();
                                } else if (option.contains('Sala Metodologias Ativas 3')) {
                                  widget.rampacdeBtn();
                                } else if (option.contains('Salas de Aula F')) {
                                  widget.rampafgBtn();
                                } else if (option.contains('Salas de Aula G')) {
                                  widget.rampafgBtn();
                                } else if (option.contains('Laboratório de Projetos')) {
                                  widget.rampajBtn();
                                } else if (option.contains('NEPRI')) {
                                  widget.rampajBtn();
                                } else if (option.contains('Auditório João Paulo II')) {
                                  widget.rampajBtn();
                                } else if (option.contains('Auditório Clélia Merloni')) {
                                  widget.rampajBtn();
                                } else if (option.contains('Salas de Aula J')) {
                                  widget.rampajBtn();
                                } else if (option.contains('Núcleo de Produção Multimídia')) {
                                  widget.rampajBtn();
                                } else if (option.contains('Laboratório de Criação em Vestuários - J301')) {
                                  widget.rampajBtn();
                                } else if (option.contains('Laboratório de Modelos e Maquetes - J309')) {
                                  widget.rampajBtn();
                                } else if (option.contains('Clínica de Fisioterapia')) {
                                  widget.rampakBtn();
                                } else if (option.contains('Laboratório Multidisciplinar')) {
                                  widget.rampakBtn();
                                } else if (option.contains('Salas de Aula K')) {
                                  widget.rampakBtn();
                                } else if (option.contains('Laboratório Zoobotânico')) {
                                  widget.rampakBtn();
                                } else if (option.contains('Laboratório de Estética e Cosmética')) {
                                  widget.rampakBtn();
                                } else if (option.contains('Salas de Aula L')) {
                                  widget.meiolBtn();
                                } else if (option.contains('Sanitários L')) {
                                  widget.meiolBtn();
                                } else if (option.contains('Salas de Aula O')) {
                                  widget.rampaoBtn();
                                } else if (option.contains('Anfiteatros Bloco O')) {
                                  widget.rampaoBtn();
                                } else if (option.contains('Sanitários O')) {
                                  widget.sanitariosoBtn();
                                } else if (option.contains('Laboratório de Enfermagem')) {
                                  widget.enfermagemBtn();
                                } else if (option.contains('Clínica de Nutrição')) {
                                  widget.enfermagemBtn();
                                } else if (option.contains('Vivencia - Bloco A/B')) {
                                  widget.viveabBtn();
                                } else if (option.contains('Vivencia - Bloco C/D/E')) {
                                  widget.vivecdeBtn();
                                } else if (option.contains('Vivencia - Bloco F/G')) {
                                  widget.vivefgBtn();
                                } else if (option.contains('Vivencia - Bloco J')) {
                                  widget.vivejBtn();
                                } else if (option.contains('Vivencia - Bloco K')) {
                                  widget.vivekBtn();
                                } else if (option.contains('Vivencia - Bloco O')) {
                                  widget.viveoBtn();
                                } else if (option.contains('Vivencia - Bloco L')) {
                                  widget.vivelBtn();
                                } else if (option.contains('Sanitários J')) {
                                  widget.sanitariosjBtn();
                                }
                              },
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all<Color>(Colors.red),
                                minimumSize: MaterialStateProperty.all<Size>(const Size(double.infinity, 40)),
                                alignment: Alignment.center,
                              ),
                              child: Text(option, style: const TextStyle(color: Colors.white)),
                            ),
                          );
                        }).toList(),
                      ],
                    );
                  }).toList(),
                  const SizedBox(height: 10),
                ],
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}

const List<String> blockKeys = [
  'A', 'B', 'C', 'D', 'E', 'F', 'G', 'J', 'K', 'L', 'O', 'Q'
];

final Map<String, Map<String, List<String>>> blockOptions = {
  'A': {
    'Térreo': ['Biblioteca', 'Vivencia - Bloco A/B'],
    '1°Andar': ['Reitoria'],
  },
  'B': {
    'Térreo': ['Vivencia - Bloco A/B', 'Secretaria Acadêmica', 'Financeiro', 'UATI'],
    '1°Andar': ['Recursos Humanos', 'Pró Reitoria Administrativa'],
  },
  'C': {
    'Térreo': [
      'Vivencia - Bloco C/D/E',
      'Lanchonete 1',
      'Lanchonete 2',
      'Loja UNISAGRADO STORE',
      'Laboratório de Nutrição',
      'Laboratório de Anatomia',
      'Sanitários - Bloco C/D/E'
    ],
    '1°Andar': ['Salas de Aula C', 'Brinquedoteca'],
  },
  'D': {
    'Térreo': ['Vivencia - Bloco C/D/E', 'Laboratório de Biociências', 'Sanitários - Bloco C/D/E'],
    '1°Andar': ['Salas de Aula D'],
  },
  'E': {
    'Térreo': [
      'Vivencia - Bloco C/D/E',
      'Laboratório de Química',
      'Laboratório de Tecnologia Farmacêutica - E007',
      'Laboratório de Análise de Medicamentos - E007',
      'Anfiteatro - E001',
      'Anfiteatro - E002',
      'Sala Metodologias Ativas 1',
      'Sanitários - Bloco C/D/E'
    ],
    '1°Andar': ['Salas de Aula E', 'Sala Metodologias Ativas 2', 'Sala Metodologias Ativas 3'],
  },
  'F': {
    'Térreo': ['Vivencia - Bloco F/G', 'Área Exatas, Humanas e Sociais', 'Laboratório de Informática'],
    '1°Andar': ['Salas de Aula F'],
  },
  'G': {
    'Térreo': [
      'Vivencia - Bloco F/G',
      'Capela',
      'Área da Saúde',
      'Central de Eventos',
      'Coordenadoria de Extensão',
      'Coordenadoria Pedagógica',
      'Comunicação',
      'Pós Graduação e Iniciação Científica',
      'Pastoral'
    ],
    '1°Andar': ['Salas de Aula G'],
  },
  'J': {
    'Térreo': ['Vivencia - Bloco J', 'Restaurante Universitário', 'Lab. de Gastronomia', 'Sanitários J'],
    '1°Andar': ['Laboratório de Projetos', 'NEPRI', 'Auditório João Paulo II', 'Auditório Clélia Merloni', 'Salas de Aula J'],
    '2°Andar': ['Salas de Aula J'],
    '3°Andar': [
      'Núcleo de Produção Multimídia',
      'Laboratório de Criação em Vestuários - J301',
      'Laboratório de Modelos e Maquetes - J309',
      'Salas de Aula J'
    ],
  },
  'K': {
    'Térreo': ['Vivencia - Bloco K', 'NUPHIS'],
    '1°Andar': ['Clínica de Fisioterapia', 'Clínica de Psicologia', 'Laboratório Multidisciplinar', 'Salas de Aula K'],
    '2°Andar': ['Laboratório Zoobotânico', 'Salas de Aula K'],
    '3°Andar': ['Laboratório de Estética e Cosmética', 'Salas de Aula K'],
  },
  'L': {
    'Térreo': [
      'Vivencia - Bloco L',
      'Anfiteatro Bloco L',
      'Laboratórios Engenharias 1',
      'Laboratórios Engenharias 2',
      'Quadra Poliesportiva',
      'Canteiro Experimental / Área de Produção Vegetal',
      'Sanitários L'
    ],
    '1°Andar': ['Salas de Aula L'],
  },
  'O': {
    'Térreo': [
      'Vivencia - Bloco O',
      'Setor de Compras / Almoxarifado',
      'Clínica de Odontologia',
      'Laboratório de Operações Unitárias',
      'Anfiteatros Bloco O',
      'Sanitários O'
    ],
    '1°Andar': ['Salas de Aula O'],
  },
  'Q': {
    'Térreo': ['Laboratório de Enfermagem', 'Clínica de Nutrição'],
  },
};
