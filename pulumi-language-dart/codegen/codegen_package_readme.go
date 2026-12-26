package codegen

import (
	"fmt"
	"strings"

	"github.com/kingwill101/pulumi-dart/pulumi-language-dart/codegen/schemair"
)

func generatedPackageReadme(spec *schemair.Package, packageName, packagePath, gitURL, gitRef string) []byte {
	gitURL = strings.TrimSpace(gitURL)
	if gitURL == "" {
		gitURL = "https://github.com/kingwill101/pulumi-dart.git"
	}
	gitRef = strings.TrimSpace(gitRef)
	if gitRef == "" {
		gitRef = "master"
	}
	description := strings.TrimSpace(spec.Description)
	if description == "" {
		description = fmt.Sprintf("Dart SDK for the Pulumi %s provider.", spec.Name)
	}
	source := fmt.Sprintf("%s/tree/%s/packages/sdks/%s", strings.TrimSuffix(gitURL, ".git"), gitRef, packagePath)
	badges := fmt.Sprintf("[![Dart source](https://img.shields.io/badge/Dart-source-0175C2)](%s)", source)
	links := fmt.Sprintf("[Stack example](%s/example/lib/stack.dart)", strings.Replace(source, "/tree/", "/blob/", 1))
	install := "Install this SDK [from Git](#use-the-sdk-from-git).\n\n"
	if spec.Parameterization == nil {
		badges = fmt.Sprintf("[![pub.dev](https://img.shields.io/pub/v/%s.svg)](https://pub.dev/packages/%s)\n", packageName, packageName) + badges
		// Azure Native has no hosted dartdoc on pub.dev.
		if packageName == "pulumi_azure_native" {
			links += fmt.Sprintf(" · [Dart modules](%s/lib)", source)
		} else {
			links += fmt.Sprintf(" · [Dart API](https://pub.dev/documentation/%s/latest/)", packageName)
		}
		links += fmt.Sprintf(" · [Pulumi Registry](https://www.pulumi.com/registry/packages/%s/)", spec.Name)
		install = fmt.Sprintf("For the published SDK, run this in your Pulumi Dart project.\n\n~~~sh\ndart pub add pulumi %s\n~~~\n\n", packageName)
	}
	if repository := strings.TrimSpace(spec.Repository); repository != "" {
		links += fmt.Sprintf(" · [Upstream provider](%s)", repository)
	}
	return []byte(fmt.Sprintf(`# %s

%s

%s

%s

## Installation

Start with the [Pulumi Dart quickstart](https://github.com/kingwill101/pulumi-dart#quickstart)
to install the CLI and Dart language host.

%s## Example

This program matches the SDK source linked above. For a published version,
check its Dart API for available arguments and outputs.

<!-- example:start -->
~~~dart
%s
~~~
<!-- example:end -->

## Preview the stack

Run these commands from the SDK directory containing Pulumi.yaml after
configuring the provider. Use an existing stack or create one with
`+"`pulumi stack init dev`"+`.

~~~sh
dart pub get
pulumi preview
~~~

Review the plan before running `+"`pulumi up`"+`. Deployed resources can incur
charges. Use `+"`pulumi destroy`"+` to remove the resources when finished.

## Use the SDK from Git

This SDK is generated from the upstream Pulumi provider schema. To use
the source version, merge these entries into your project’s pubspec.yaml.
The override keeps the SDK and your stack on the same runtime source.

~~~yaml
dependencies:
  pulumi: any
  %s:
    git:
      url: %s
      path: packages/sdks/%s
      ref: %s
dependency_overrides:
  pulumi:
    git:
      url: %s
      path: packages/pulumi-dart
      ref: %s
~~~
`, packageName, badges, description, links, install, strings.TrimSpace(string(generatedPackageExampleStack(packageName))), packageName, gitURL, packagePath, gitRef, gitURL, gitRef))
}
