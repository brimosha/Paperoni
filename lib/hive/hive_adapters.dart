import 'package:hive_ce/hive_ce.dart';

import '../models/paper.dart';
import '../models/record.dart';

@GenerateAdapters([AdapterSpec<Paper>(), AdapterSpec<Record>()])
part 'hive_adapters.g.dart';
