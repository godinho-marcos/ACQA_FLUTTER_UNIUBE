import 'package:flutter/material.dart';

void main() {
  runApp(const Aplicativo());
}

class Aplicativo extends StatelessWidget {
  const Aplicativo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const TelaLogin(),
    );
  }
}

class TelaLogin extends StatefulWidget {
  const TelaLogin({super.key});

  @override
  State<TelaLogin> createState() => _TelaLoginState();
}

class _TelaLoginState extends State<TelaLogin> {
  final usuarioCtrl = TextEditingController();
  final senhaCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: usuarioCtrl,
              decoration: const InputDecoration(labelText: 'Usuário'),
            ),
            TextField(
              controller: senhaCtrl,
              decoration: const InputDecoration(labelText: 'Senha'),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TelaCalendario()),
                );
              },
              child: const Text('Entrar'),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TelaCadastro()),
                );
              },
              child: const Text('Criar conta'),
            )
          ],
        ),
      ),
    );
  }
}

class TelaCadastro extends StatefulWidget {
  const TelaCadastro({super.key});

  @override
  State<TelaCadastro> createState() => _TelaCadastroState();
}

class _TelaCadastroState extends State<TelaCadastro> {
  final usuarioCtrl = TextEditingController();
  final senhaCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastro')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: usuarioCtrl,
              decoration: const InputDecoration(labelText: 'Novo usuário'),
            ),
            TextField(
              controller: senhaCtrl,
              decoration: const InputDecoration(labelText: 'Nova senha'),
              obscureText: true,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Registrar'),
            )
          ],
        ),
      ),
    );
  }
}

class TelaCalendario extends StatefulWidget {
  const TelaCalendario({super.key});

  @override
  State<TelaCalendario> createState() => _TelaCalendarioState();
}

class _TelaCalendarioState extends State<TelaCalendario> {
  DateTime dataSelecionada = DateTime.now();
  Map<String, List<Tarefa>> tarefasPorDia = {};

  @override
  Widget build(BuildContext context) {
    String chaveDia = formatarData(dataSelecionada);
    tarefasPorDia.putIfAbsent(chaveDia, () => []);
    List<Tarefa> tarefas = tarefasPorDia[chaveDia]!..sort(ordenarTarefas);

    return Scaffold(
      appBar: AppBar(title: const Text('Calendário de Tarefas')),
      body: Column(
        children: [
          const SizedBox(height: 10),
          CalendarDatePicker(
            initialDate: dataSelecionada,
            firstDate: DateTime(2020),
            lastDate: DateTime(2030),
            onDateChanged: (d) => setState(() => dataSelecionada = d),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: tarefas.length,
              itemBuilder: (context, index) {
                final tarefa = tarefas[index];
                return ListTile(
                  title: Text(tarefa.titulo),
                  leading: Checkbox(
                    value: tarefa.concluida,
                    onChanged: (v) => setState(() => tarefa.concluida = v ?? false),
                  ),
                );
              },
            ),
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => adicionarTarefa(chaveDia),
        child: const Icon(Icons.add),
      ),
    );
  }

  int ordenarTarefas(Tarefa a, Tarefa b) {
    if (a.concluida != b.concluida) {
      return a.concluida ? 1 : -1;
    }
    return a.titulo.toLowerCase().compareTo(b.titulo.toLowerCase());
  }

  String formatarData(DateTime d) => "${d.year}-${d.month}-${d.day}";

  void adicionarTarefa(String chaveDia) {
    final ctrl = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Nova Tarefa'),
        content: TextField(
          controller: ctrl,
          decoration: const InputDecoration(labelText: 'Título da tarefa'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              if (ctrl.text.trim().isNotEmpty) {
                setState(() {
                  tarefasPorDia[chaveDia]!.add(Tarefa(ctrl.text.trim()));
                });
              }
              Navigator.pop(context);
            },
            child: const Text('Adicionar'),
          ),
        ],
      ),
    );
  }
}

class Tarefa {
  String titulo;
  bool concluida;
  Tarefa(this.titulo, {this.concluida = false});
}