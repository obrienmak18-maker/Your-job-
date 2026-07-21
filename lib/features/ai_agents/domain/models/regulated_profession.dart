/// Represents the categories of professions, particularly regulated ones.
enum ProfessionCategory {
  medical,
  legal,
  aviation,
  military,
  police,
  general,
}

/// Helper class to handle logic for regulated professions.
class RegulatedProfessionHelper {
  /// Maps a career ID to its profession category.
  /// This should eventually be loaded from the backend.
  static ProfessionCategory getCategoryForCareer(String careerId) {
    switch (careerId.toLowerCase()) {
      case 'medecin':
      case 'infirmier':
      case 'pharmacien':
        return ProfessionCategory.medical;
      case 'avocat':
      case 'notaire':
        return ProfessionCategory.legal;
      case 'pilote':
        return ProfessionCategory.aviation;
      case 'militaire':
      case 'soldat':
        return ProfessionCategory.military;
      case 'policier':
      case 'gendarme':
        return ProfessionCategory.police;
      default:
        return ProfessionCategory.general;
    }
  }

  /// Determines if a career is a regulated profession.
  static bool isRegulated(String careerId) {
    return getCategoryForCareer(careerId) != ProfessionCategory.general;
  }
}
