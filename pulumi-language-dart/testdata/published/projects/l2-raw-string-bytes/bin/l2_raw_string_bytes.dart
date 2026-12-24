import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_bytesink/index.dart' as pulumi_bytesink_index;
import 'package:pulumi_bytesource/index.dart' as pulumi_bytesource_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final source = pulumi_bytesource_index.ResourceType('source', args: .new(base64: .input('AGhlbGxvIID+/yB3b3JsZPAo'), ));
    final sink = pulumi_bytesink_index.ResourceType('sink', args: .new(bytes: .input(pulumi.output(source.bytes).apply<String>((value) => (value).toString())), expectBase64: .input(pulumi.output(source.base64).apply<String>((value) => (value).toString())), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
