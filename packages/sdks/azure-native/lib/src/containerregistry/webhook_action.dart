import 'package:pulumi/pulumi.dart' as pulumi;

enum WebhookAction(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePush("push"),
  valueDelete("delete"),
  valueQuarantine("quarantine"),
  valueChartPush("chart_push"),
  valueChartDelete("chart_delete");

  static WebhookAction fromValue(String value) => switch (value) {
    "push" => .valuePush,
    "delete" => .valueDelete,
    "quarantine" => .valueQuarantine,
    "chart_push" => .valueChartPush,
    "chart_delete" => .valueChartDelete,
    _ => throw ArgumentError('Unknown WebhookAction value: $value'),
  };
}
