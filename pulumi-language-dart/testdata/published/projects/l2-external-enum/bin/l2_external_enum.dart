import 'package:pulumi/pulumi.dart' as pulumi;

import 'package:pulumi_enum/index.dart' as pulumi_enum_index;
import 'package:pulumi_extenumref/index.dart' as pulumi_extenumref_index;

class GeneratedStack extends pulumi.Stack {
  late final List<pulumi.OutputProperty> _outputProperties;

  GeneratedStack() {
    final myRes = pulumi_enum_index.Res('myRes', args: .new(intEnum: .input(pulumi_enum_index.IntEnum.fromValue(1)), stringEnum: .input(pulumi_enum_index.StringEnum.fromValue('one')), ));
    final mySink = pulumi_extenumref_index.Sink('mySink', args: .new(stringEnum: .input(pulumi_enum_index.StringEnum.fromValue('two')), ));

    _outputProperties = [
    ];
  }

  @override
  List<pulumi.OutputProperty> getOutputProperties() => _outputProperties;
}

Future<void> main() async {
  await pulumi.Deployment.runOrThrow(() => GeneratedStack());
}
