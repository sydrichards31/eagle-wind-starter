enum FeatureFlag { example }

Map<FeatureFlag, bool> _capabilityStatus = {FeatureFlag.example: false};

class FeatureFlagService {
  bool isEnabled(FeatureFlag flag) {
    return _capabilityStatus[flag] ?? false;
  }
}
