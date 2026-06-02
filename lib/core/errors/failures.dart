abstract class Failure {
  final String message;
  const Failure(this.message);
}

class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message);
}

class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}

class MLInferenceFailure extends Failure {
  const MLInferenceFailure(super.message);
}

class AssetLoadFailure extends Failure {
  const AssetLoadFailure(super.message);
}

class AuthFailure extends Failure {
  const AuthFailure(super.message);
}

class ExportFailure extends Failure {
  const ExportFailure(super.message);
}
