import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

void main() {
  runApp(MyApp());
}
// Iniciales del equipo applea6a_j_q_c_g_r_m
// Johan Quinde Bustos


class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'applea6a_j_q_c_g_r_m',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    SexoPage(),
    TelefonoPage(),
    PersonaPage(),
    AboutPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("applea6a_j_q_c_g_r_m")),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Sexo'),
          BottomNavigationBarItem(icon: Icon(Icons.phone), label: 'Telefono'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Persona'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Acerca de'),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
      ),
    );
  }
}

// --- MODELOS ---
class Sexo {
  final String idsexo;
  final String nombre;

  Sexo({required this.idsexo, required this.nombre});

  factory Sexo.fromJson(Map<String, dynamic> json) {
    return Sexo(
      idsexo: json['idsexo'].toString(),
      nombre: json['nombre'],
    );
  }
}

class Telefono {
  final String idtelefono;
  final String numero;

  Telefono({required this.idtelefono, required this.numero});

  factory Telefono.fromJson(Map<String, dynamic> json) {
    return Telefono(
      idtelefono: json['idtelefono'].toString(),
      numero: json['numero'],
    );
  }
}

class Persona {
  final String idpersona;
  final String nombres;
  final String apellidos;
  final String elsexo;
  final String elestadocivil;
  final String fechanacimiento;

  Persona({
    required this.idpersona,
    required this.nombres,
    required this.apellidos,
    required this.elsexo,
    required this.elestadocivil,
    required this.fechanacimiento,
  });

  factory Persona.fromJson(Map<String, dynamic> json) {
    return Persona(
      idpersona: json['idpersona'].toString(),
      nombres: json['nombres'] ?? 'N/A',
      apellidos: json['apellidos'] ?? 'N/A',
      elsexo: json['elsexo'] ?? 'N/A',
      elestadocivil: json['elestadocivil'] ?? 'N/A',
      fechanacimiento: json['fechanacimiento'] ?? 'N/A',
    );
  }
}

// --- PÁGINAS ---
class SexoPage extends StatefulWidget {
  @override
  _SexoPageState createState() => _SexoPageState();
}

class _SexoPageState extends State<SexoPage> {
  List<Sexo> _sexoList = [];
  List<Sexo> _filteredSexoList = [];
  String _searchText = '';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchSexoData();
  }

  Future<void> _fetchSexoData() async {
    setState(() {
      _isLoading = true;
    });
    try {
      final response = await http.get(Uri.parse('https://educaysoft.org/apple6b/app/controllers/SexoController.php?action=api'));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          _sexoList = data.map((item) => Sexo.fromJson(item)).toList();
          _filteredSexoList = _sexoList;
        });
      } else {
        throw Exception('Error al cargar datos de Sexo: ${response.statusCode}');
      }
    } catch (e) {
      print('Error al obtener datos de Sexo: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _filterSearch(String query) {
    setState(() {
      _searchText = query;
      _filteredSexoList = _sexoList
          .where((item) =>
              item.nombre.toLowerCase().contains(query.toLowerCase()) ||
              item.idsexo.contains(query))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            onChanged: _filterSearch,
            decoration: InputDecoration(
              labelText: 'Buscar Sexo',
              hintText: 'Ingrese nombres o ID',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
            ),
          ),
        ),
        Expanded(
          child: _isLoading
              ? Center(child: CircularProgressIndicator())
              : _filteredSexoList.isEmpty
                  ? Center(child: Text("No hay datos de Sexo disponibles"))
                  : ListView.builder(
                      itemCount: _filteredSexoList.length,
                      itemBuilder: (context, index) {
                        final sexo = _filteredSexoList[index];
                        return Card(
                          margin: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                          elevation: 2.0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: ListTile(
                            leading: Icon(Icons.people, color: Colors.blueAccent),
                            title: Text(sexo.nombre, style: TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text("ID: ${sexo.idsexo}"),
                            trailing: Icon(Icons.arrow_forward_ios, size: 16.0),
                            onTap: () {
                              print('Sexo seleccionado: ${sexo.nombre}');
                            },
                          ),
                        );
                      },
                    ),
        ),
      ],
    );
  }
}

class TelefonoPage extends StatefulWidget {
  @override
  _TelefonoPageState createState() => _TelefonoPageState();
}

class _TelefonoPageState extends State<TelefonoPage> {
  List<Telefono> _telefonoList = [];
  List<Telefono> _filteredTelefonoList = [];
  String _searchText = '';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchTelefonoData();
  }

  Future<void> _fetchTelefonoData() async {
    setState(() {
      _isLoading = true;
    });
    try {
      final response = await http.get(Uri.parse('https://educaysoft.org/apple6b/app/controllers/TelefonoController.php?action=api'));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          _telefonoList = data.map((item) => Telefono.fromJson(item)).toList();
          _filteredTelefonoList = _telefonoList;
        });
      } else {
        throw Exception('Error al cargar datos de Telefono: ${response.statusCode}');
      }
    } catch (e) {
      print('Error al obtener datos de Telefono: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _filterSearch(String query) {
    setState(() {
      _searchText = query;
      _filteredTelefonoList = _telefonoList
          .where((item) =>
              item.numero.toLowerCase().contains(query.toLowerCase()) ||
              item.idtelefono.contains(query))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            onChanged: _filterSearch,
            decoration: InputDecoration(
              labelText: 'Buscar Telefono',
              hintText: 'Ingrese numeros o ID',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
            ),
          ),
        ),
        Expanded(
          child: _isLoading
              ? Center(child: CircularProgressIndicator())
              : _filteredTelefonoList.isEmpty
                  ? Center(child: Text("No hay datos de Telefono disponibles"))
                  : ListView.builder(
                      itemCount: _filteredTelefonoList.length,
                      itemBuilder: (context, index) {
                        final telefono = _filteredTelefonoList[index];
                        return Card(
                          margin: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                          elevation: 2.0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: ListTile(
                            leading: Icon(Icons.phone, color: Colors.green),
                            title: Text(telefono.numero, style: TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Text("ID: ${telefono.idtelefono}"),
                            trailing: Icon(Icons.arrow_forward_ios, size: 16.0),
                            onTap: () {
                              print('Telefono seleccionado: ${telefono.numero}');
                            },
                          ),
                        );
                      },
                    ),
        ),
      ],
    );
  }
}

class PersonaPage extends StatefulWidget {
  @override
  _PersonaPageState createState() => _PersonaPageState();
}

class _PersonaPageState extends State<PersonaPage> {
  List<Persona> _personaList = [];
  List<Persona> _filteredPersonaList = [];
  String _searchText = '';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchPersonaData();
  }

  Future<void> _fetchPersonaData() async {
    setState(() {
      _isLoading = true;
    });
    try {
      final response = await http.get(Uri.parse('https://educaysoft.org/apple6b/app/controllers/PersonaController.php?action=api'));
      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        setState(() {
          _personaList = data.map((item) => Persona.fromJson(item)).toList();
          _filteredPersonaList = _personaList;
        });
      } else {
        throw Exception('Error al cargar datos de Persona: ${response.statusCode}');
      }
    } catch (e) {
      print('Error al obtener datos de Persona: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _filterSearch(String query) {
    setState(() {
      _searchText = query;
      _filteredPersonaList = _personaList
          .where((item) =>
              item.nombres.toLowerCase().contains(query.toLowerCase()) ||
              item.apellidos.toLowerCase().contains(query.toLowerCase()) ||
              item.fechanacimiento.contains(query))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            onChanged: _filterSearch,
            decoration: InputDecoration(
              labelText: 'Buscar Persona',
              hintText: 'Ingrese nombres, apellidos o cédula',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
            ),
          ),
        ),
        Expanded(
          child: _isLoading
              ? Center(child: CircularProgressIndicator())
              : _filteredPersonaList.isEmpty
                  ? Center(child: Text("No hay datos de Persona disponibles"))
                  : ListView.builder(
                      itemCount: _filteredPersonaList.length,
                      itemBuilder: (context, index) {
                        final persona = _filteredPersonaList[index];
                        return Card(
                          margin: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                          elevation: 2.0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                          child: ListTile(
                            leading: Icon(Icons.person, color: Colors.orange),
                            title: Text("${persona.nombres} ${persona.apellidos}", style: TextStyle(fontWeight: FontWeight.bold)),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Fechanacimiento: ${persona.fechanacimiento}"),
                                Text("Sexo: ${persona.elsexo}"),
                                Text("Estado Civil: ${persona.elestadocivil}"),
                              ],
                            ),
                            trailing: Icon(Icons.arrow_forward_ios, size: 16.0),
                            onTap: () {
                              print('Persona seleccionada: ${persona.nombres} ${persona.apellidos}');
                            },
                          ),
                        );
                      },
                    ),
        ),
      ],
    );
  }
}

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.apps, size: 80, color: Colors.blue),
          SizedBox(height: 20),
          Text(
            'applea6a_j_q_c_g_r_m',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),
          Text(
            'Sistema de Gestión Integrado',
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}