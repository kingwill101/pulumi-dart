import 'package:pulumi/pulumi.dart' as pulumi;

class const ProviderFeaturesSubscription({
  final pulumi.Input<bool?>? preventCancellationOnDestroy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'preventCancellationOnDestroy': ?preventCancellationOnDestroy,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      preventCancellationOnDestroy: pulumi.decodeOptionalInput(
        map['preventCancellationOnDestroy'],
        pulumi.decodeBool,
      ),
    );
  }
}
