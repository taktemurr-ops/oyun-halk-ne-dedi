import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_halk_ne_dedi/oyun_halk_ne_dedi.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(halkConfig.title.length, 33);
    expect(halkConfig.tagline.length, 33);
    for (final s in halkConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(halkConfig.gameId, halkId);
    expect(halkRules.gameId, halkId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(halkRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: halkId, optionalMechanics: halkRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(halkRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
