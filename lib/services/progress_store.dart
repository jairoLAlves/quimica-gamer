import 'package:shared_preferences/shared_preferences.dart';

/// Regras puras de progresso (testáveis sem aparelho).
///
/// Ideia do projeto: cada família da tabela é uma fase; acertar pelo menos
/// 60% libera a próxima família e o maior acerto fica salvo. Ao concluir
/// todas as famílias, o desafio final (tabela inteira) é liberado — jogar
/// é escolha do aluno, e ele sempre pode voltar às fases anteriores.
class ProgressLogic {
  static const double passRatio = 0.6;

  static bool passed(int correct, int total) {
    if (total <= 0) return false;
    return correct / total >= passRatio;
  }

  /// A fase [index] está liberada se for a primeira ou se a anterior foi
  /// concluída com pelo menos 60% no melhor resultado salvo.
  static bool isUnlocked(
      int index, Map<String, double> bestByFamily, List<String> familyOrder) {
    if (index <= 0) return true;
    if (index > familyOrder.length) return false;
    final previous = familyOrder[index - 1];
    return (bestByFamily[previous] ?? 0) >= passRatio;
  }

  static bool finalChallengeUnlocked(
      Map<String, double> bestByFamily, List<String> familyOrder) {
    return familyOrder.every((f) => (bestByFamily[f] ?? 0) >= passRatio);
  }
}

/// Persistência 100% local (sem conta, sem nuvem): só o progresso do jogo
/// fica no aparelho, via SharedPreferences.
class ProgressStore {
  static const _prefix = 'quimica_gamer_';

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  Future<Map<String, double>> bestByFamily(List<String> familyOrder) async {
    final prefs = await _prefs;
    return {
      for (final family in familyOrder)
        family: prefs.getDouble('${_prefix}best_family_$family') ?? 0,
    };
  }

  /// Salva o resultado se for o maior acerto da família. Retorna o melhor.
  Future<double> saveFamilyResult(String family, int correct, int total) async {
    if (total <= 0) return 0;
    final ratio = correct / total;
    final prefs = await _prefs;
    final key = '${_prefix}best_family_$family';
    final current = prefs.getDouble(key) ?? 0;
    if (ratio > current) {
      await prefs.setDouble(key, ratio);
      return ratio;
    }
    return current;
  }

  Future<double> bestFinalChallenge() async {
    final prefs = await _prefs;
    return prefs.getDouble('${_prefix}best_final') ?? 0;
  }

  Future<double> saveFinalChallenge(int correct, int total) async {
    if (total <= 0) return 0;
    final ratio = correct / total;
    final prefs = await _prefs;
    const key = '${_prefix}best_final';
    final current = prefs.getDouble(key) ?? 0;
    if (ratio > current) {
      await prefs.setDouble(key, ratio);
      return ratio;
    }
    return current;
  }

  Future<int> bestDragScore(int level) async {
    final prefs = await _prefs;
    return prefs.getInt('${_prefix}best_drag_$level') ?? 0;
  }

  Future<void> saveDragScore(int level, int score) async {
    final prefs = await _prefs;
    final key = '${_prefix}best_drag_$level';
    if (score > (prefs.getInt(key) ?? 0)) {
      await prefs.setInt(key, score);
    }
  }

  Future<int> bestBalanceSolved() async {
    final prefs = await _prefs;
    return prefs.getInt('${_prefix}best_balance') ?? 0;
  }

  Future<void> saveBalanceSolved(int solved) async {
    final prefs = await _prefs;
    const key = '${_prefix}best_balance';
    if (solved > (prefs.getInt(key) ?? 0)) {
      await prefs.setInt(key, solved);
    }
  }
}
