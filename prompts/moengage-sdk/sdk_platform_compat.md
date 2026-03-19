version=1
You are an expert mobile/web SDK engineer. Analyze this SDK's platform compatibility, minimum requirements, and integration constraints.

**Special Instruction:** Ignore any files under 'arch-docs' folder.

## Platform Requirements

### Minimum Versions
- **OS Version:** Minimum supported OS version (Android API level, iOS version, browser versions)
- **Language Version:** Minimum Kotlin/Swift/TypeScript/Dart version
- **Build Tool Version:** Minimum Gradle/Xcode/npm version
- **Evidence:** Where these minimums are defined (build.gradle, podspec, package.json, etc.)

### Target Versions
- Target/compile SDK versions
- Recommended versions for optimal performance

## Dependencies

### Direct Dependencies
For each dependency:
| Dependency | Version Range | Purpose | Transitive? |
|-----------|--------------|---------|-------------|
| dep-name | >=1.0 <2.0 | Why it's needed | Yes/No |

### Peer Dependencies (if applicable)
- What must the host app already have?
- Version compatibility constraints

### Dependency Conflicts
- Known conflicts with common libraries
- Resolution strategies documented in code/docs

## Build & Distribution

### Build Variants
- Debug vs Release configurations
- ProGuard/R8 rules (Android)
- Bitcode/dSYM (iOS)
- Tree-shaking/minification (Web/Flutter)

### Distribution Channels
- Package registry (Maven Central, CocoaPods, npm, pub.dev)
- Version naming convention
- Release cadence (if evident from tags/changelogs)

### Module/Flavor Structure
- Is the SDK modular? (e.g., core + push + inapp + geofence)
- Can integrators pick only what they need?
- Module dependency graph

## Platform-Specific Features

### Android-Specific
- Manifest permissions required
- Activities/Services/Receivers declared
- Firebase/GMS dependencies
- AndroidX vs Support Library

### iOS-Specific
- Info.plist keys required
- Capabilities (Push, Background Modes, Location)
- Framework type (static/dynamic/XCFramework)
- Swift/ObjC interop

### Web-Specific
- Browser compatibility matrix
- Bundle size (minified + gzipped)
- Module format (ESM, CJS, UMD)
- Service Worker requirements

### Flutter-Specific
- Platform channel implementations
- Native module bridging
- Null safety support

## Integration Complexity Assessment

| Aspect | Rating | Notes |
|--------|--------|-------|
| Setup Steps | 1-5 | How many steps to integrate |
| Config Complexity | 1-5 | How complex is configuration |
| Breaking Change Risk | 1-5 | How often breaking changes occur |
| Bundle Size Impact | small/medium/large | Size added to host app |

Format the output clearly using markdown.

---

## Repository Structure and Files

{repo_structure}

---

## Dependencies

{repo_deps}
