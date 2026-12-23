// lib/data/data_registry.dart
import 'khada_zabar_data.dart' as khada_zabar_data;
import 'khada_zer_data.dart' as khada_zer_data;
import 'lafze_allah_data.dart' as lafze_allah_data;
import 'letters_data.dart' as letters_data;
import 'madd_ka_bayan_data.dart' as madd_ka_bayan_data;
import 'mashq_sukoon_jazm_data.dart' as mashq_sukoon_jazm_data;
import 'matrayen_data.dart' as matrayen_data;
import 'namaz_attahiyat_data.dart' as namaz_attahiyat_data;
import 'namaz_ayatul_kursi_data.dart' as namaz_ayatul_kursi_data;
import 'namaz_dua_e_qunoot_data.dart' as namaz_dua_e_qunoot_data;
import 'namaz_dua_salam_data.dart' as namaz_dua_salam_data;
import 'namaz_durood_sharif_data.dart' as namaz_durood_sharif_data;
import 'namaz_ruku_sujud_data.dart' as namaz_ruku_sujud_data;
import 'namaz_sana_tawwudh_data.dart' as namaz_sana_tawwudh_data;
import 'namaz_surah_falaq_data.dart' as namaz_surah_falaq_data;
import 'namaz_surah_fatiha_data.dart' as namaz_surah_fatiha_data;
import 'namaz_surah_ikhlas_data.dart' as namaz_surah_ikhlas_data;
import 'namaz_surah_kafirun_data.dart' as namaz_surah_kafirun_data;
import 'namaz_surah_nas_data.dart' as namaz_surah_nas_data;
import 'pesh_data.dart' as pesh_data;
import 'qamari_shamsi_data.dart' as qamari_shamsi_data;
import 'ra_bareek_data.dart' as ra_bareek_data;
import 'ra_pur_data.dart' as ra_pur_data;
import 'rasmul_khat_part1_data.dart' as rasmul_khat_part1_data;
import 'rasmul_khat_part2_data.dart' as rasmul_khat_part2_data;
import 'rasmul_khat_part3_data.dart' as rasmul_khat_part3_data;
import 'rasmul_khat_part4_data.dart' as rasmul_khat_part4_data;
import 'takhti_18_tashdeed_maah_tashdeed_data.dart' as takhti_18_tashdeed_maah_tashdeed_data;
import 'takhti_20_tashdeed_hurufe_madda_data.dart' as takhti_20_tashdeed_hurufe_madda_data;
import 'takhti_21_hurufe_muqattaat_data.dart' as takhti_21_hurufe_muqattaat_data;
import 'takhti_26_ijraye_qawaid_part1_data.dart' as takhti_26_ijraye_qawaid_part1_data;
import 'takhti_26_ijraye_qawaid_part2_data.dart' as takhti_26_ijraye_qawaid_part2_data;
import 'takhti_6_mashq_data.dart' as takhti_6_mashq_data;
import 'takhti_6_mashq_part2_data.dart' as takhti_6_mashq_part2_data;
import 'takhti_6_mashq_part3_data.dart' as takhti_6_mashq_part3_data;
import 'tanween_wa_noone_sakin_data.dart' as tanween_wa_noone_sakin_data;
import 'tashdeed_part1_data.dart' as tashdeed_part1_data;
import 'tashdeed_part2_data.dart' as tashdeed_part2_data;
import 'ulta_pesh_data.dart' as ulta_pesh_data;
import 'waw_leen_data.dart' as waw_leen_data;
import 'waw_madda_data.dart' as waw_madda_data;
import 'ya_leen_data.dart' as ya_leen_data;
import 'ya_madda_data.dart' as ya_madda_data;
import 'zabar_data.dart' as zabar_data;
import 'zer_data.dart' as zer_data;

class LessonRegistryEntry {
  final String id;
  final String filePath;
  final String className;
  final String accessor;
  final List<dynamic> Function() loadItems;

  const LessonRegistryEntry({
    required this.id,
    required this.filePath,
    required this.className,
    required this.accessor,
    required this.loadItems,
  });
}

List<dynamic> _safeLoad(List<dynamic> Function() loader) {
  try {
    return loader();
  } catch (_) {
    return const <dynamic>[];
  }
}

class NoorDataRegistry {
  NoorDataRegistry._();

  static final List<LessonRegistryEntry> entries = [
    LessonRegistryEntry(
      id: 'khada_zabar',
      filePath: 'lib/data/khada_zabar_data.dart',
      className: 'KhadaZabarData',
      accessor: 'items',
      loadItems: () => _safeLoad(() => khada_zabar_data.KhadaZabarData.items),
    ),
    LessonRegistryEntry(
      id: 'khada_zer',
      filePath: 'lib/data/khada_zer_data.dart',
      className: 'KhadaZerData',
      accessor: 'items',
      loadItems: () => _safeLoad(() => khada_zer_data.KhadaZerData.items),
    ),
    LessonRegistryEntry(
      id: 'lafze_allah',
      filePath: 'lib/data/lafze_allah_data.dart',
      className: 'LafzeAllahData',
      accessor: 'sections',
      loadItems: () => _safeLoad(() => lafze_allah_data.LafzeAllahData.sections),
    ),
    LessonRegistryEntry(
      id: 'letters',
      filePath: 'lib/data/letters_data.dart',
      className: 'LettersData',
      accessor: 'letters',
      loadItems: () => _safeLoad(() => letters_data.LettersData.letters),
    ),
    LessonRegistryEntry(
      id: 'madd_ka_bayan',
      filePath: 'lib/data/madd_ka_bayan_data.dart',
      className: 'MaddKaBayanData',
      accessor: 'sections',
      loadItems: () => _safeLoad(() => madd_ka_bayan_data.MaddKaBayanData.sections),
    ),
    LessonRegistryEntry(
      id: 'mashq_sukoon_jazm',
      filePath: 'lib/data/mashq_sukoon_jazm_data.dart',
      className: 'MashqSukoonJazmData',
      accessor: 'rows',
      loadItems: () => _safeLoad(() => mashq_sukoon_jazm_data.MashqSukoonJazmData.rows),
    ),
    LessonRegistryEntry(
      id: 'matrayen',
      filePath: 'lib/data/matrayen_data.dart',
      className: 'MatrayenData',
      accessor: 'items',
      loadItems: () => _safeLoad(() => matrayen_data.MatrayenData.items),
    ),
    LessonRegistryEntry(
      id: 'namaz_attahiyat',
      filePath: 'lib/data/namaz_attahiyat_data.dart',
      className: 'NamazAttahiyatData',
      accessor: 'segments',
      loadItems: () => _safeLoad(() => namaz_attahiyat_data.NamazAttahiyatData.segments),
    ),
    LessonRegistryEntry(
      id: 'namaz_ayatul_kursi',
      filePath: 'lib/data/namaz_ayatul_kursi_data.dart',
      className: 'NamazAyatulKursiData',
      accessor: 'lines',
      loadItems: () => _safeLoad(() => namaz_ayatul_kursi_data.NamazAyatulKursiData.lines),
    ),
    LessonRegistryEntry(
      id: 'namaz_dua_e_qunoot',
      filePath: 'lib/data/namaz_dua_e_qunoot_data.dart',
      className: 'NamazDuaEQunootData',
      accessor: 'lines',
      loadItems: () => _safeLoad(() => namaz_dua_e_qunoot_data.NamazDuaEQunootData.lines),
    ),
    LessonRegistryEntry(
      id: 'namaz_dua_salam',
      filePath: 'lib/data/namaz_dua_salam_data.dart',
      className: 'NamazDuaSalamData',
      accessor: 'duaLines',
      loadItems: () => _safeLoad(() => namaz_dua_salam_data.NamazDuaSalamData.duaLines),
    ),
    LessonRegistryEntry(
      id: 'namaz_durood_sharif',
      filePath: 'lib/data/namaz_durood_sharif_data.dart',
      className: 'NamazDuroodSharifData',
      accessor: 'lines',
      loadItems: () => _safeLoad(() => namaz_durood_sharif_data.NamazDuroodSharifData.lines),
    ),
    LessonRegistryEntry(
      id: 'namaz_ruku_sujud',
      filePath: 'lib/data/namaz_ruku_sujud_data.dart',
      className: 'NamazRukuSujudData',
      accessor: 'items',
      loadItems: () => _safeLoad(() => namaz_ruku_sujud_data.NamazRukuSujudData.items),
    ),
    LessonRegistryEntry(
      id: 'namaz_sana_tawwudh',
      filePath: 'lib/data/namaz_sana_tawwudh_data.dart',
      className: 'NamazSanaTawwudhData',
      accessor: 'items',
      loadItems: () => _safeLoad(() => namaz_sana_tawwudh_data.NamazSanaTawwudhData.items),
    ),
    LessonRegistryEntry(
      id: 'namaz_surah_falaq',
      filePath: 'lib/data/namaz_surah_falaq_data.dart',
      className: 'NamazSurahFalaqData',
      accessor: 'verses',
      loadItems: () => _safeLoad(() => namaz_surah_falaq_data.NamazSurahFalaqData.verses),
    ),
    LessonRegistryEntry(
      id: 'namaz_surah_fatiha',
      filePath: 'lib/data/namaz_surah_fatiha_data.dart',
      className: 'NamazSurahFatihaData',
      accessor: 'verses',
      loadItems: () => _safeLoad(() => namaz_surah_fatiha_data.NamazSurahFatihaData.verses),
    ),
    LessonRegistryEntry(
      id: 'namaz_surah_ikhlas',
      filePath: 'lib/data/namaz_surah_ikhlas_data.dart',
      className: 'NamazSurahIkhlasData',
      accessor: 'verses',
      loadItems: () => _safeLoad(() => namaz_surah_ikhlas_data.NamazSurahIkhlasData.verses),
    ),
    LessonRegistryEntry(
      id: 'namaz_surah_kafirun',
      filePath: 'lib/data/namaz_surah_kafirun_data.dart',
      className: 'NamazSurahKafirunData',
      accessor: 'verses',
      loadItems: () => _safeLoad(() => namaz_surah_kafirun_data.NamazSurahKafirunData.verses),
    ),
    LessonRegistryEntry(
      id: 'namaz_surah_nas',
      filePath: 'lib/data/namaz_surah_nas_data.dart',
      className: 'NamazSurahNasData',
      accessor: 'verses',
      loadItems: () => _safeLoad(() => namaz_surah_nas_data.NamazSurahNasData.verses),
    ),
    LessonRegistryEntry(
      id: 'pesh',
      filePath: 'lib/data/pesh_data.dart',
      className: 'PeshData',
      accessor: 'items',
      loadItems: () => _safeLoad(() => pesh_data.PeshData.items),
    ),
    LessonRegistryEntry(
      id: 'qamari_shamsi',
      filePath: 'lib/data/qamari_shamsi_data.dart',
      className: 'QamariShamsiData',
      accessor: 'sections',
      loadItems: () => _safeLoad(() => qamari_shamsi_data.QamariShamsiData.sections),
    ),
    LessonRegistryEntry(
      id: 'ra_bareek',
      filePath: 'lib/data/ra_bareek_data.dart',
      className: 'RaBareekData',
      accessor: 'rows',
      loadItems: () => _safeLoad(() => ra_bareek_data.RaBareekData.rows),
    ),
    LessonRegistryEntry(
      id: 'ra_pur',
      filePath: 'lib/data/ra_pur_data.dart',
      className: 'RaPurData',
      accessor: 'rows',
      loadItems: () => _safeLoad(() => ra_pur_data.RaPurData.rows),
    ),
    LessonRegistryEntry(
      id: 'rasmul_khat_part1',
      filePath: 'lib/data/rasmul_khat_part1_data.dart',
      className: 'RasmulKhatPart1Data',
      accessor: 'blocks',
      loadItems: () => _safeLoad(() => rasmul_khat_part1_data.RasmulKhatPart1Data.blocks),
    ),
    LessonRegistryEntry(
      id: 'rasmul_khat_part2',
      filePath: 'lib/data/rasmul_khat_part2_data.dart',
      className: 'RasmulKhatPart2Data',
      accessor: 'blocks',
      loadItems: () => _safeLoad(() => rasmul_khat_part2_data.RasmulKhatPart2Data.blocks),
    ),
    LessonRegistryEntry(
      id: 'rasmul_khat_part3',
      filePath: 'lib/data/rasmul_khat_part3_data.dart',
      className: 'RasmulKhatPart3Data',
      accessor: 'rows',
      loadItems: () => _safeLoad(() => rasmul_khat_part3_data.RasmulKhatPart3Data.rows),
    ),
    LessonRegistryEntry(
      id: 'rasmul_khat_part4',
      filePath: 'lib/data/rasmul_khat_part4_data.dart',
      className: 'RasmulKhatPart4Data',
      accessor: 'groups',
      loadItems: () => _safeLoad(() => rasmul_khat_part4_data.RasmulKhatPart4Data.groups),
    ),
    LessonRegistryEntry(
      id: 'takhti_18_tashdeed_maah_tashdeed',
      filePath: 'lib/data/takhti_18_tashdeed_maah_tashdeed_data.dart',
      className: 'Takhti18TashdeedMaahTashdeedData',
      accessor: 'rows',
      loadItems: () => _safeLoad(() => takhti_18_tashdeed_maah_tashdeed_data.Takhti18TashdeedMaahTashdeedData.rows),
    ),
    LessonRegistryEntry(
      id: 'takhti_20_tashdeed_hurufe_madda',
      filePath: 'lib/data/takhti_20_tashdeed_hurufe_madda_data.dart',
      className: 'Takhti20TashdeedHurufeMaddaData',
      accessor: 'items',
      loadItems: () => _safeLoad(() => takhti_20_tashdeed_hurufe_madda_data.Takhti20TashdeedHurufeMaddaData.items),
    ),
    LessonRegistryEntry(
      id: 'takhti_21_hurufe_muqattaat',
      filePath: 'lib/data/takhti_21_hurufe_muqattaat_data.dart',
      className: 'Takhti21HurufeMuqattaatData',
      accessor: 'rows',
      loadItems: () => _safeLoad(() => takhti_21_hurufe_muqattaat_data.Takhti21HurufeMuqattaatData.rows),
    ),
    LessonRegistryEntry(
      id: 'takhti_26_ijraye_qawaid_part1',
      filePath: 'lib/data/takhti_26_ijraye_qawaid_part1_data.dart',
      className: 'Takhti26IjrayeQawaidPart1Data',
      accessor: 'rows',
      loadItems: () => _safeLoad(() => takhti_26_ijraye_qawaid_part1_data.Takhti26IjrayeQawaidPart1Data.rows),
    ),
    LessonRegistryEntry(
      id: 'takhti_26_ijraye_qawaid_part2',
      filePath: 'lib/data/takhti_26_ijraye_qawaid_part2_data.dart',
      className: 'Takhti26IjrayeQawaidPart2Data',
      accessor: 'rows',
      loadItems: () => _safeLoad(() => takhti_26_ijraye_qawaid_part2_data.Takhti26IjrayeQawaidPart2Data.rows),
    ),
    LessonRegistryEntry(
      id: 'takhti_6_mashq',
      filePath: 'lib/data/takhti_6_mashq_data.dart',
      className: 'Takhti6MashqData',
      accessor: 'lines',
      loadItems: () => _safeLoad(() => takhti_6_mashq_data.Takhti6MashqData.lines),
    ),
    LessonRegistryEntry(
      id: 'takhti_6_mashq_part2',
      filePath: 'lib/data/takhti_6_mashq_part2_data.dart',
      className: 'Takhti6MashqPart2Data',
      accessor: 'lines',
      loadItems: () => _safeLoad(() => takhti_6_mashq_part2_data.Takhti6MashqPart2Data.lines),
    ),
    LessonRegistryEntry(
      id: 'takhti_6_mashq_part3',
      filePath: 'lib/data/takhti_6_mashq_part3_data.dart',
      className: 'Takhti6MashqPart3Data',
      accessor: 'items',
      loadItems: () => _safeLoad(() => takhti_6_mashq_part3_data.Takhti6MashqPart3Data.items),
    ),
    LessonRegistryEntry(
      id: 'tanween_wa_noone_sakin',
      filePath: 'lib/data/tanween_wa_noone_sakin_data.dart',
      className: 'TanweenWaNooneSakinData',
      accessor: 'rows',
      loadItems: () => _safeLoad(() => tanween_wa_noone_sakin_data.TanweenWaNooneSakinData.rows),
    ),
    LessonRegistryEntry(
      id: 'tashdeed_part1',
      filePath: 'lib/data/tashdeed_part1_data.dart',
      className: 'TashdeedPart1Data',
      accessor: 'rows',
      loadItems: () => _safeLoad(() => tashdeed_part1_data.TashdeedPart1Data.rows),
    ),
    LessonRegistryEntry(
      id: 'tashdeed_part2',
      filePath: 'lib/data/tashdeed_part2_data.dart',
      className: 'TashdeedPart2Data',
      accessor: 'rows',
      loadItems: () => _safeLoad(() => tashdeed_part2_data.TashdeedPart2Data.rows),
    ),
    LessonRegistryEntry(
      id: 'ulta_pesh',
      filePath: 'lib/data/ulta_pesh_data.dart',
      className: 'UltaPeshData',
      accessor: 'items',
      loadItems: () => _safeLoad(() => ulta_pesh_data.UltaPeshData.items),
    ),
    LessonRegistryEntry(
      id: 'waw_leen',
      filePath: 'lib/data/waw_leen_data.dart',
      className: 'WawLeenData',
      accessor: 'rows',
      loadItems: () => _safeLoad(() => waw_leen_data.WawLeenData.rows),
    ),
    LessonRegistryEntry(
      id: 'waw_madda',
      filePath: 'lib/data/waw_madda_data.dart',
      className: 'WawMaddaData',
      accessor: 'rows',
      loadItems: () => _safeLoad(() => waw_madda_data.WawMaddaData.rows),
    ),
    LessonRegistryEntry(
      id: 'ya_leen',
      filePath: 'lib/data/ya_leen_data.dart',
      className: 'YaLeenData',
      accessor: 'rows',
      loadItems: () => _safeLoad(() => ya_leen_data.YaLeenData.rows),
    ),
    LessonRegistryEntry(
      id: 'ya_madda',
      filePath: 'lib/data/ya_madda_data.dart',
      className: 'YaMaddaData',
      accessor: 'rows',
      loadItems: () => _safeLoad(() => ya_madda_data.YaMaddaData.rows),
    ),
    LessonRegistryEntry(
      id: 'zabar',
      filePath: 'lib/data/zabar_data.dart',
      className: 'ZabarData',
      accessor: 'items',
      loadItems: () => _safeLoad(() => zabar_data.ZabarData.items),
    ),
    LessonRegistryEntry(
      id: 'zer',
      filePath: 'lib/data/zer_data.dart',
      className: 'ZerData',
      accessor: 'items',
      loadItems: () => _safeLoad(() => zer_data.ZerData.items),
    ),
  ];
}


import 'abhyas_data.dart' as abhyas_data;
import 'abhyas_khada_zabar_words_data.dart' as abhyas_khada_zabar_words_data;
import 'abhyas_khada_zer_words_data.dart' as abhyas_khada_zer_words_data;
import 'abhyas_madda_words_data.dart' as abhyas_madda_words_data;
import 'abhyas_pesh_words_data.dart' as abhyas_pesh_words_data;
import 'abhyas_tanween_words_data.dart' as abhyas_tanween_words_data;
import 'abhyas_three_letter_words_data.dart' as abhyas_three_letter_words_data;
import 'abhyas_ulta_pesh_words_data.dart' as abhyas_ulta_pesh_words_data;
import 'abhyas_waw_leen_words_data.dart' as abhyas_waw_leen_words_data;
import 'abhyas_waw_pesh_words_data.dart' as abhyas_waw_pesh_words_data;
    LessonRegistryEntry(
      id: 'abhyas_data',
      filePath: 'lib/data/abhyas_data.dart',
      className: 'AbhyasData',
      accessor: 'items',
      loadItems: () => _safeLoad(() => abhyas_data.AbhyasData.items),
    ),
    LessonRegistryEntry(
      id: 'abhyas_khada_zabar_words',
      filePath: 'lib/data/abhyas_khada_zabar_words_data.dart',
      className: 'AbhyasKhadaZabarWordsData',
      accessor: 'items',
      loadItems: () => _safeLoad(
        () => abhyas_khada_zabar_words_data.AbhyasKhadaZabarWordsData.items,
      ),
    ),
    LessonRegistryEntry(
      id: 'abhyas_khada_zer_words',
      filePath: 'lib/data/abhyas_khada_zer_words_data.dart',
      className: 'AbhyasKhadaZerWordsData',
      accessor: 'items',
      loadItems: () => _safeLoad(
        () => abhyas_khada_zer_words_data.AbhyasKhadaZerWordsData.items,
      ),
    ),
    LessonRegistryEntry(
      id: 'abhyas_madda_words',
      filePath: 'lib/data/abhyas_madda_words_data.dart',
      className: 'AbhyasMaddaWordsData',
      accessor: 'items',
      loadItems: () => _safeLoad(
        () => abhyas_madda_words_data.AbhyasMaddaWordsData.items,
      ),
    ),
    LessonRegistryEntry(
      id: 'abhyas_pesh_words',
      filePath: 'lib/data/abhyas_pesh_words_data.dart',
      className: 'AbhyasPeshWordsData',
      accessor: 'items',
      loadItems: () => _safeLoad(
        () => abhyas_pesh_words_data.AbhyasPeshWordsData.items,
      ),
    ),
    LessonRegistryEntry(
      id: 'abhyas_tanween_words',
      filePath: 'lib/data/abhyas_tanween_words_data.dart',
      className: 'AbhyasTanweenWordsData',
      accessor: 'items',
      loadItems: () => _safeLoad(
        () => abhyas_tanween_words_data.AbhyasTanweenWordsData.items,
      ),
    ),
    LessonRegistryEntry(
      id: 'abhyas_three_letter_words',
      filePath: 'lib/data/abhyas_three_letter_words_data.dart',
      className: 'AbhyasThreeLetterWordsData',
      accessor: 'items',
      loadItems: () => _safeLoad(
        () => abhyas_three_letter_words_data.AbhyasThreeLetterWordsData.items,
      ),
    ),
    LessonRegistryEntry(
      id: 'abhyas_ulta_pesh_words',
      filePath: 'lib/data/abhyas_ulta_pesh_words_data.dart',
      className: 'AbhyasUltaPeshWordsData',
      accessor: 'items',
      loadItems: () => _safeLoad(
        () => abhyas_ulta_pesh_words_data.AbhyasUltaPeshWordsData.items,
      ),
    ),
    LessonRegistryEntry(
      id: 'abhyas_waw_leen_words',
      filePath: 'lib/data/abhyas_waw_leen_words_data.dart',
      className: 'AbhyasWawLeenWordsData',
      accessor: 'items',
      loadItems: () => _safeLoad(
        () => abhyas_waw_leen_words_data.AbhyasWawLeenWordsData.items,
      ),
    ),
    LessonRegistryEntry(
      id: 'abhyas_waw_pesh_words',
      filePath: 'lib/data/abhyas_waw_pesh_words_data.dart',
      className: 'AbhyasWawPeshWordsData',
      accessor: 'items',
      loadItems: () => _safeLoad(
        () => abhyas_waw_pesh_words_data.AbhyasWawPeshWordsData.items,
      ),
    ),
