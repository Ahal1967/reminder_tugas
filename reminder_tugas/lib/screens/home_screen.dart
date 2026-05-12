import 'package:flutter/material.dart';
import '../models/task.dart';
import 'add_task_screen.dart';
import 'detail_task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'Tugas Pemrograman Flutter',
      description: 'Membuat aplikasi Reminder Tugas',
      deadline: DateTime(2024, 5, 25, 23, 59),
      priority: 'Tinggi',
    ),
    Task(
      id: '2',
      title: 'Tugas Basis Data',
      description: 'Membuat ERD dan normalisasi',
      deadline: DateTime(2024, 5, 20, 23, 59),
      priority: 'Sedang',
      isDone: true,
    ),
    Task(
      id: '3',
      title: 'Tugas Jaringan Komputer',
      description: 'Membuat laporan topologi jaringan',
      deadline: DateTime(2024, 5, 30, 23, 59),
      priority: 'Rendah',
    ),
    Task(
      id: '4',
      title: 'Tugas UI/UX',
      description: 'Membuat desain aplikasi mobile',
      deadline: DateTime(2024, 5, 18, 23, 59),
      priority: 'Tinggi',
      isDone: true,
    ),
  ];

  String _filter = 'Semua';

  List<Task> get _filteredTasks {
    if (_filter == 'Belum Selesai')
      return _tasks.where((e) => !e.isDone).toList();
    if (_filter == 'Selesai') return _tasks.where((e) => e.isDone).toList();
    return _tasks;
  }

  Route _route(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (_, animation, secondaryAnimation) => page,
      transitionsBuilder: (_, animation, secondaryAnimation, child) {
        final tween = Tween(
          begin: const Offset(1, 0),
          end: Offset.zero,
        ).chain(CurveTween(curve: Curves.easeOutCubic));

        return SlideTransition(
          position: animation.drive(tween),
          child: FadeTransition(opacity: animation, child: child),
        );
      },
    );
  }

  Future<void> _openAdd() async {
    final task =
        await Navigator.of(context).push(_route(const AddTaskScreen()));
    if (task != null) {
      setState(() => _tasks.insert(0, task));
    }
  }

  Future<void> _openDetail(Task task) async {
    await Navigator.of(context).push(
      _route(
        DetailTaskScreen(
          task: task,
          onDelete: () => setState(() => _tasks.remove(task)),
        ),
      ),
    );
    setState(() {});
  }

  String _dateText(DateTime d) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'Mei',
      'Jun',
      'Jul',
      'Agu',
      'Sep',
      'Okt',
      'Nov',
      'Des'
    ];
    return '${d.day} ${months[d.month - 1]} ${d.year} '
        '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
  }

  Color _priorityColor(String priority) {
    switch (priority) {
      case 'Tinggi':
        return const Color(0xFFFB7185);
      case 'Sedang':
        return const Color(0xFFFBBF24);
      default:
        return const Color(0xFF34D399);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu_rounded, size: 28),
        title: const Text('Reminder Tugas'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.search_rounded, size: 26),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: const Color(0xFF2A2F3A)),
        ),
      ),
      floatingActionButton: SizedBox(
        width: 66,
        height: 66,
        child: FloatingActionButton(
          onPressed: _openAdd,
          elevation: 0,
          backgroundColor: const Color(0xFFE5E7EB),
          shape: const CircleBorder(
            side: BorderSide(color: Color(0xFF2A2F3A), width: 1.2),
          ),
          child: const Icon(Icons.add, color: Colors.black, size: 34),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 18, 16, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Halo, Mahasiswa!',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 2),
                Text(
                  'Jangan lupa selesaikan tugas hari ini ✌',
                  style: TextStyle(fontSize: 13, color: Color(0xFFA7B0BE)),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
            child: Row(
              children: [
                _FilterChip(
                  text: 'Semua',
                  selected: _filter == 'Semua',
                  onTap: () => setState(() => _filter = 'Semua'),
                ),
                const SizedBox(width: 10),
                _FilterChip(
                  text: 'Belum Selesai',
                  selected: _filter == 'Belum Selesai',
                  onTap: () => setState(() => _filter = 'Belum Selesai'),
                ),
                const SizedBox(width: 10),
                _FilterChip(
                  text: 'Selesai',
                  selected: _filter == 'Selesai',
                  onTap: () => setState(() => _filter = 'Selesai'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
              itemCount: _filteredTasks.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final t = _filteredTasks[index];
                return InkWell(
                  onTap: () => _openDetail(t),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(14, 14, 12, 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF171A21),
                      borderRadius: BorderRadius.circular(14),
                      border:
                          Border.all(color: const Color(0xFF2A2F3A), width: 1),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          margin: const EdgeInsets.only(top: 2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: const Color(0xFFE5E7EB), width: 1.6),
                          ),
                          child: t.isDone
                              ? const Icon(Icons.check,
                                  size: 18, color: Color(0xFFE5E7EB))
                              : const SizedBox.shrink(),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      t.title,
                                      style: TextStyle(
                                        fontSize: 15.2,
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xFFF5F7FA),
                                        decoration: t.isDone
                                            ? TextDecoration.lineThrough
                                            : null,
                                        decorationColor:
                                            const Color(0xFFF5F7FA),
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 10,
                                    height: 10,
                                    decoration: BoxDecoration(
                                      color: _priorityColor(t.priority),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                t.description,
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFFA7B0BE),
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.calendar_today_outlined,
                                    size: 16,
                                    color: Color(0xFFA7B0BE),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    _dateText(t.deadline),
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: Color(0xFFA7B0BE),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Padding(
                          padding: EdgeInsets.only(top: 34),
                          child: Icon(
                            Icons.chevron_right_rounded,
                            size: 24,
                            color: Color(0xFFA7B0BE),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String text;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.text,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFE5E7EB) : const Color(0xFF171A21),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFF2A2F3A), width: 1),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w500,
              color: selected ? Colors.black : const Color(0xFFF5F7FA),
            ),
          ),
        ),
      ),
    );
  }
}
