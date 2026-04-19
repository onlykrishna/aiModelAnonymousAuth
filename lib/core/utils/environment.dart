enum Environment { local, test, prod }

extension EnvironmentExtension on Environment {
  String get description {
    switch (this) {
      case Environment.local:
        return 'local';
      case Environment.test:
        return 'test';
      case Environment.prod:
        return 'prod';
    }
  }
}

