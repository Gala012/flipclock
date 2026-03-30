import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../db_focus_flip_clock/data.dart';
import '../../db_focus_flip_clock/db_focus_flip_clock_entity.dart';
import '../../services/user_preferences.dart';
import '../../utils/index.dart';
class FocusFlipClockFocusSetupLogic extends GetxController {
  final _db = AppDatabase.to;
  final _prefs = UserPreferences.to;
  final RxInt currentTab = 0.obs;
  final RxDouble duration = 25.0.obs;
  final RxBool isUnlimited = false.obs;
  final RxList<FocusLabel> labels = <FocusLabel>[].obs;
  Rx<FocusLabel?> selectedLabel = Rx<FocusLabel?>(null);
  final RxList<ExamSegment> examSegments = <ExamSegment>[].obs;
  static const List<String> modeKeys = ['normal', 'flip', 'exam'];
  @override
  void onInit() {
    super.onInit();
    duration.value = _prefs.lastFocusDuration.toDouble();
    loadLabels();
    loadExamSegments();
  }
  Future<void> loadLabels() async {
    try {
      final result = await _db.getLabels();
      labels.assignAll(result);
    } catch (e) {
      errorToast('Failed to load labels');
    }
  }
  Future<void> loadExamSegments() async {
    try {
      final result = await _db.getExamSegments();
      examSegments.assignAll(result);
    } catch (e) {
      errorToast('Failed to load exam segments');
    }
  }
  void showDurationEditDialog() {
    final ctrl = TextEditingController(
      text: isUnlimited.value ? '' : duration.value.toInt().toString(),
    );
    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xFF1E2937),
        title: Text('Set Duration', style: TextStyle(color: Colors.white, fontSize: 16)),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: '1 - 999 min',
            hintStyle: TextStyle(color: Colors.grey),
            suffixText: 'min',
            suffixStyle: TextStyle(color: Colors.grey),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final val = int.tryParse(ctrl.text.trim()) ?? 0;
              if (val < 1 || val > 999) {
                errorToast('Duration must be 1 - 999 min');
                return;
              }
              duration.value = val.toDouble();
              isUnlimited.value = false;
              Get.back();
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
  void selectLabel(FocusLabel label) {
    selectedLabel.value = label;
  }
  void showCreateLabelDialog() {
    final nameCtrl = TextEditingController();
    final colorOptions = [
      '#F59E0B', '#3B82F6', '#22C55E', '#EF4444',
      '#A855F7', '#EC4899', '#06B6D4', '#F97316',
    ];
    final selectedColor = '#F59E0B'.obs;
    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFF59E0B).withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.add_circle_outline, color: Color(0xFFF59E0B), size: 20),
            ),
            const SizedBox(width: 12),
            const Text(
              'Create New Label',
              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: nameCtrl,
                autofocus: true,
                style: const TextStyle(color: Colors.white, fontSize: 15),
                decoration: InputDecoration(
                  hintText: 'Enter label name...',
                  hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                  filled: true,
                  fillColor: const Color(0xFF334155),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Color(0xFFF59E0B), width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Choose Color',
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12),
              Obx(() => Wrap(
                spacing: 12,
                runSpacing: 12,
                children: colorOptions.map((c) {
                  final col = Color(int.parse(c.replaceFirst('#', '0xFF')));
                  final picked = selectedColor.value == c;
                  return GestureDetector(
                    onTap: () => selectedColor.value = c,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: picked ? 36 : 32,
                      height: picked ? 36 : 32,
                      decoration: BoxDecoration(
                        color: col,
                        shape: BoxShape.circle,
                        border: picked
                            ? Border.all(color: Colors.white, width: 3)
                            : Border.all(color: Colors.white24, width: 1),
                        boxShadow: picked
                            ? [
                                BoxShadow(
                                  color: col.withOpacity(0.5),
                                  blurRadius: 8,
                                  spreadRadius: 2,
                                ),
                              ]
                            : null,
                      ),
                      child: picked ? const Icon(Icons.check, color: Colors.white, size: 18) : null,
                    ),
                  );
                }).toList(),
              )),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: Text(
              'Cancel',
              style: TextStyle(color: Colors.grey.shade400),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF59E0B),
              foregroundColor: const Color(0xFF0F172A),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () async {
              final name = nameCtrl.text.trim();
              if (name.isEmpty) {
                errorToast('Please enter label name');
                return;
              }
              await _addLabel(name, selectedColor.value);
              Get.back();
            },
            child: const Text(
              'Create',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
  Future<void> _addLabel(String name, String color) async {
    try {
      final label = FocusLabel(
        name: name,
        color: color,
        createdAt: DateTime.now().toString(),
      );
      final id = await _db.insertLabel(label);
      if (id > 0) {
        await loadLabels();
        successToast('Label added');
      } else {
        errorToast('Failed to add label');
      }
    } catch (e) {
      errorToast('Failed to add label');
    }
  }
  Future<void> _deleteLabel(int id) async {
    try {
      await _db.deleteLabel(id);
      if (selectedLabel.value?.id == id) {
        selectedLabel.value = null;
      }
      await loadLabels();
    } catch (e) {
      errorToast('Failed to delete label');
    }
  }
  void showAddExamSegment() {
    final nameCtrl = TextEditingController();
    final minCtrl = TextEditingController();
    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xFF1E2937),
        title: const Text('Add Exam Section', style: TextStyle(color: Colors.white, fontSize: 16)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              autofocus: true,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: 'Section name',
                hintStyle: TextStyle(color: Colors.grey),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: minCtrl,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: 'Duration (min)',
                hintStyle: TextStyle(color: Colors.grey),
                suffixText: 'min',
                suffixStyle: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () async {
              final name = nameCtrl.text.trim();
              final mins = int.tryParse(minCtrl.text.trim()) ?? 0;
              if (name.isEmpty) {
                errorToast('Section name is required');
                return;
              }
              if (mins < 1) {
                errorToast('Duration must be at least 1 min');
                return;
              }
              await _addExamSegment(name, mins);
              Get.back();
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
  Future<void> _addExamSegment(String name, int minutes) async {
    try {
      final seg = ExamSegment(
        name: name,
        durationMinutes: minutes,
        sortOrder: examSegments.length,
        createdAt: DateTime.now().toString(),
      );
      await _db.insertExamSegment(seg);
      await loadExamSegments();
    } catch (e) {
      errorToast('Failed to add section');
    }
  }
  Future<void> deleteExamSegment(int id) async {
    try {
      await _db.deleteExamSegment(id);
      await loadExamSegments();
    } catch (e) {
      errorToast('Failed to delete section');
    }
  }
  void startFocus() {
    final mode = modeKeys[currentTab.value];
    final totalSeconds = isUnlimited.value ? 0 : (duration.value.toInt() * 60);
    if (mode == 'exam' && !isUnlimited.value) {
      final totalExam = examSegments.fold(0, (sum, s) => sum + s.durationMinutes);
      if (totalExam > duration.value.toInt()) {
        errorToast('Exam sections exceed total duration');
        return;
      }
    }
    _prefs.lastFocusDuration = duration.value.toInt();
    Get.toNamed('/focus_running', arguments: {
      'totalSeconds': totalSeconds,
      'mode': mode,
      'labelId': selectedLabel.value?.id,
      'labelName': selectedLabel.value?.name,
      'labelColor': selectedLabel.value?.color,
      'isUnlimited': isUnlimited.value,
      'examSegments': examSegments.map((e) => e.toMap()).toList(),
    });
  }
}
class LabelPicker extends StatefulWidget {
  final FocusFlipClockFocusSetupLogic logic;
  const LabelPicker({super.key, required this.logic});
  @override
  State<LabelPicker> createState() => _LabelPickerState();
}
class _LabelPickerState extends State<LabelPicker> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF59E0B).withOpacity(0.15),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.label_outline, color: Color(0xFFF59E0B), size: 20),
              ),
              const SizedBox(width: 12),
              const Text(
                'Focus Label',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              InkWell(
                onTap: () => widget.logic.showCreateLabelDialog(),
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF59E0B).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFF59E0B), width: 1),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.add, color: Color(0xFFF59E0B), size: 16),
                      SizedBox(width: 4),
                      Text(
                        'New',
                        style: TextStyle(
                          color: Color(0xFFF59E0B),
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Obx(() {
            if (widget.logic.labels.isEmpty) {
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 24),
                alignment: Alignment.center,
                child: Column(
                  children: [
                    Icon(Icons.label_off_outlined, color: Colors.grey.shade600, size: 48),
                    const SizedBox(height: 12),
                    Text(
                      'No labels yet',
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Create your first label',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              );
            }
            return Column(
              children: widget.logic.labels.map((label) {
                final isSelected = widget.logic.selectedLabel.value?.id == label.id;
                final color = Color(int.parse(label.color.replaceFirst('#', '0xFF')));
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? color.withOpacity(0.1) : const Color(0xFF334155),
                    borderRadius: BorderRadius.circular(12),
                    border: isSelected ? Border.all(color: color, width: 1.5) : null,
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    leading: Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: color.withOpacity(0.4),
                            blurRadius: 6,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                    ),
                    title: Text(
                      label.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (isSelected)
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF22C55E).withOpacity(0.15),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.check,
                              color: Color(0xFF22C55E),
                              size: 16,
                            ),
                          ),
                        const SizedBox(width: 8),
                        InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () async {
                            await widget.logic._deleteLabel(label.id!);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            child: const Icon(
                              Icons.delete_outline,
                              color: Colors.grey,
                              size: 20,
                            ),
                          ),
                        ),
                      ],
                    ),
                    onTap: () => widget.logic.selectLabel(label),
                  ),
                );
              }).toList(),
            );
          }),
        ],
      ),
    );
  }
}
