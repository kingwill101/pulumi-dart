import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines whether to propagate the tags from the task definition to the Amazon EBS volume. Tags can only propagate to a ``SERVICE`` specified in ``ServiceVolumeConfiguration``. If no value is specified, the tags aren't propagated.
enum EBSTagSpecificationPropagateTags(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  sERVICE("SERVICE"),
  tASKDEFINITION("TASK_DEFINITION");

  static EBSTagSpecificationPropagateTags fromValue(String value) =>
      switch (value) {
        "SERVICE" => .sERVICE,
        "TASK_DEFINITION" => .tASKDEFINITION,
        _ => throw ArgumentError(
          'Unknown EBSTagSpecificationPropagateTags value: $value',
        ),
      };
}
