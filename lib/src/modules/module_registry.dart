import 'package:material_ui/material_ui.dart';

import '../exercises/day_for_date/day_for_date_screen.dart';
import '../exercises/knights_tour/knights_tour_screen.dart';
import '../exercises/magic_square/magic_square_screen.dart';
import '../exercises/mental_math/mental_math_screen.dart';
import 'training_module.dart';

/// Ids of all modules; also the storage keys of their results.
abstract final class ModuleIds {
  static const magicSquare = 'magic-square';
  static const dayForDate = 'day-for-date';
  static const mentalMath = 'mental-math';
  static const giantMemory = 'giant-memory';
  static const knightsTour = 'knights-tour';
  static const sequences = 'sequences';
  static const billetReading = 'billet-reading';
}

abstract final class Modules {
  static final magicSquare = TrainingModule(
    id: ModuleIds.magicSquare,
    category: ModuleCategory.calculation,
    icon: Icons.grid_on,
    titleOf: (l) => l.exerciseMagicSquare,
    descriptionOf: (l) => l.exerciseMagicSquareDescription,
    trainer: (_) => const MagicSquareScreen(),
  );

  static final dayForDate = TrainingModule(
    id: ModuleIds.dayForDate,
    category: ModuleCategory.calculation,
    icon: Icons.calendar_month,
    titleOf: (l) => l.exerciseDayForDate,
    descriptionOf: (l) => l.exerciseDayForDateDescription,
    trainer: (_) => const DayForDateScreen(),
  );

  static final mentalMath = TrainingModule(
    id: ModuleIds.mentalMath,
    category: ModuleCategory.calculation,
    icon: Icons.bolt,
    titleOf: (l) => l.exerciseMentalMath,
    descriptionOf: (l) => l.exerciseMentalMathDescription,
    trainer: (_) => const MentalMathScreen(),
  );

  // Planned (Lastenheft ch. 7, 9, 10); trainer follows in later releases.
  static final giantMemory = TrainingModule(
    id: ModuleIds.giantMemory,
    category: ModuleCategory.memory,
    icon: Icons.format_list_numbered,
    titleOf: (l) => l.exerciseGiantMemory,
    descriptionOf: (l) => l.exerciseGiantMemoryDescription,
  );

  static final knightsTour = TrainingModule(
    id: ModuleIds.knightsTour,
    category: ModuleCategory.memory,
    icon: Icons.grid_4x4,
    titleOf: (l) => l.exerciseKnightsTour,
    descriptionOf: (l) => l.exerciseKnightsTourDescription,
    trainer: (_) => const KnightsTourScreen(),
  );

  static final sequences = TrainingModule(
    id: ModuleIds.sequences,
    category: ModuleCategory.memory,
    icon: Icons.style,
    titleOf: (l) => l.exerciseSequences,
    descriptionOf: (l) => l.exerciseSequencesDescription,
  );

  static final billetReading = TrainingModule(
    id: ModuleIds.billetReading,
    category: ModuleCategory.memory,
    icon: Icons.draw,
    titleOf: (l) => l.exerciseBilletReading,
    descriptionOf: (l) => l.exerciseBilletReadingDescription,
  );
}

/// All modules in home screen order.
final List<TrainingModule> moduleRegistry = [
  Modules.magicSquare,
  Modules.dayForDate,
  Modules.mentalMath,
  Modules.giantMemory,
  Modules.knightsTour,
  Modules.sequences,
  Modules.billetReading,
];

TrainingModule? moduleById(String? id) {
  for (final m in moduleRegistry) {
    if (m.id == id) return m;
  }
  return null;
}
