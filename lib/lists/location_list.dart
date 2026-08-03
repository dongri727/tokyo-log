/// 東京都の全62区市町村と、各自治体の本庁舎を代表点とした座標。
///
/// 緯度・経度は十進度。3dx / 3dy / 3dz は使用しない。
/// 名称検索の入力値と [name] を完全一致させて利用する想定。
class MunicipalityLocation {
  final String name;
  final double latitude;
  final double longitude;

  const MunicipalityLocation({
    required this.name,
    required this.latitude,
    required this.longitude,
  });
}

const List<MunicipalityLocation> tokyoMunicipalities = [
  MunicipalityLocation(name: '千代田区', latitude: 35.6941626, longitude: 139.7535624),
  MunicipalityLocation(name: '中央区', latitude: 35.6708550, longitude: 139.7720520),
  MunicipalityLocation(name: '港区', latitude: 35.6578941, longitude: 139.7510529),
  MunicipalityLocation(name: '新宿区', latitude: 35.6938602, longitude: 139.7034472),
  MunicipalityLocation(name: '文京区', latitude: 35.7079560, longitude: 139.7522660),
  MunicipalityLocation(name: '台東区', latitude: 35.7126306, longitude: 139.7797736),
  MunicipalityLocation(name: '墨田区', latitude: 35.7107104, longitude: 139.8014450),
  MunicipalityLocation(name: '江東区', latitude: 35.6726469, longitude: 139.8173038),
  MunicipalityLocation(name: '品川区', latitude: 35.6092112, longitude: 139.7301980),
  MunicipalityLocation(name: '目黒区', latitude: 35.6414070, longitude: 139.6982740),
  MunicipalityLocation(name: '大田区', latitude: 35.5614175, longitude: 139.7160671),
  MunicipalityLocation(name: '世田谷区', latitude: 35.6465296, longitude: 139.6532504),
  MunicipalityLocation(name: '渋谷区', latitude: 35.6637650, longitude: 139.6978121),
  MunicipalityLocation(name: '中野区', latitude: 35.7075733, longitude: 139.6638502),
  MunicipalityLocation(name: '杉並区', latitude: 35.6996335, longitude: 139.6362902),
  MunicipalityLocation(name: '豊島区', latitude: 35.7261146, longitude: 139.7167199),
  MunicipalityLocation(name: '北区', latitude: 35.7527840, longitude: 139.7336830),
  MunicipalityLocation(name: '荒川区', latitude: 35.7360997, longitude: 139.7833688),
  MunicipalityLocation(name: '板橋区', latitude: 35.7509780, longitude: 139.7092960),
  MunicipalityLocation(name: '練馬区', latitude: 35.7357638, longitude: 139.6516645),
  MunicipalityLocation(name: '足立区', latitude: 35.7748726, longitude: 139.8045086),
  MunicipalityLocation(name: '葛飾区', latitude: 35.7434539, longitude: 139.8472360),
  MunicipalityLocation(name: '江戸川区', latitude: 35.7068462, longitude: 139.8684393),
  MunicipalityLocation(name: '八王子市', latitude: 35.6664119, longitude: 139.3160567),
  MunicipalityLocation(name: '立川市', latitude: 35.7140050, longitude: 139.4078624),
  MunicipalityLocation(name: '武蔵野市', latitude: 35.7178140, longitude: 139.5660577),
  MunicipalityLocation(name: '三鷹市', latitude: 35.6835109, longitude: 139.5595602),
  MunicipalityLocation(name: '青梅市', latitude: 35.7880394, longitude: 139.2754537),
  MunicipalityLocation(name: '府中市', latitude: 35.6690115, longitude: 139.4769889),
  MunicipalityLocation(name: '昭島市', latitude: 35.7047615, longitude: 139.3538881),
  MunicipalityLocation(name: '調布市', latitude: 35.6503070, longitude: 139.5403230),
  MunicipalityLocation(name: '町田市', latitude: 35.5465309, longitude: 139.4385809),
  MunicipalityLocation(name: '小金井市', latitude: 35.6994804, longitude: 139.5030358),
  MunicipalityLocation(name: '小平市', latitude: 35.7286365, longitude: 139.4774728),
  MunicipalityLocation(name: '日野市', latitude: 35.6710806, longitude: 139.3948451),
  MunicipalityLocation(name: '東村山市', latitude: 35.7544453, longitude: 139.4684046),
  MunicipalityLocation(name: '国分寺市', latitude: 35.6966888, longitude: 139.4692327),
  MunicipalityLocation(name: '国立市', latitude: 35.6840604, longitude: 139.4412836),
  MunicipalityLocation(name: '福生市', latitude: 35.7387229, longitude: 139.3267427),
  MunicipalityLocation(name: '狛江市', latitude: 35.6348245, longitude: 139.5787278),
  MunicipalityLocation(name: '東大和市', latitude: 35.7451287, longitude: 139.4261662),
  MunicipalityLocation(name: '清瀬市', latitude: 35.7852908, longitude: 139.5267997),
  MunicipalityLocation(name: '東久留米市', latitude: 35.7580638, longitude: 139.5289155),
  MunicipalityLocation(name: '武蔵村山市', latitude: 35.7548383, longitude: 139.3875279),
  MunicipalityLocation(name: '多摩市', latitude: 35.6362059, longitude: 139.4461360),
  MunicipalityLocation(name: '稲城市', latitude: 35.6380397, longitude: 139.5044737),
  MunicipalityLocation(name: '羽村市', latitude: 35.7677395, longitude: 139.3113769),
  MunicipalityLocation(name: 'あきる野市', latitude: 35.7292280, longitude: 139.2943839),
  MunicipalityLocation(name: '西東京市', latitude: 35.7257230, longitude: 139.5383519),
  MunicipalityLocation(name: '瑞穂町', latitude: 35.7719067, longitude: 139.3539785),
  MunicipalityLocation(name: '日の出町', latitude: 35.7421440, longitude: 139.2574430),
  MunicipalityLocation(name: '檜原村', latitude: 35.7268300, longitude: 139.1489020),
  MunicipalityLocation(name: '奥多摩町', latitude: 35.8095401, longitude: 139.0961815),
  MunicipalityLocation(name: '大島町', latitude: 34.7498301, longitude: 139.3638275),
  MunicipalityLocation(name: '利島村', latitude: 34.5291037, longitude: 139.2819766),
  MunicipalityLocation(name: '新島村', latitude: 34.3250041, longitude: 139.2162499),
  MunicipalityLocation(name: '神津島村', latitude: 34.2053935, longitude: 139.1343590),
  MunicipalityLocation(name: '三宅村', latitude: 34.1206333, longitude: 139.5225417),
  MunicipalityLocation(name: '御蔵島村', latitude: 33.8973706, longitude: 139.5958098),
  MunicipalityLocation(name: '八丈町', latitude: 33.1070634, longitude: 139.7909523),
  MunicipalityLocation(name: '青ヶ島村', latitude: 32.4667104, longitude: 139.7635274),
  MunicipalityLocation(name: '小笠原村', latitude: 27.0943789, longitude: 142.1919435),
];

MunicipalityLocation? findTokyoMunicipality(String name) {
  final normalized = name.trim();

  for (final municipality in tokyoMunicipalities) {
    if (municipality.name == normalized) {
      return municipality;
    }
  }
  return null;
}
