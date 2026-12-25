import 'package:flutter/material.dart';
import '../models/chemical_element.dart';

class ElementsData {
  static final Map<String, String> categoryNames = {
    'gases_nobres': 'Gases Nobres',
    'semimetais': 'Semimetais',
    'metais_alcalinos': 'Metais Alcalinos',
    'metais_alcalino_terrosos': 'Metais Alcalino-Terrosos',
    'halogenios': 'Halogênios',
    'nao_metais': 'Não-Metais',
    'metais_transicao': 'Metais de Transição',
    'metais_representativos': 'Outros Metais',
    'lantanideos': 'Lantanídeos',
    'actinideos': 'Actinídeos',
  };

  static final Map<String, Color> categoryColors = {
    'gases_nobres': const Color(0xFFFF6EC7),
    'semimetais': const Color(0xFFA9E34D),
    'metais_alcalinos': const Color(0xFFFFA94D),
    'metais_alcalino_terrosos': const Color(0xFFFFD43B),
    'halogenios': const Color(0xFFFF6B6B),
    'nao_metais': const Color(0xFF4DABF7),
    'metais_transicao': const Color(0xFFFF922B),
    'metais_representativos': const Color(0xFF74C0FC),
    'lantanideos': const Color(0xFFFCC419),
    'actinideos': const Color(0xFFE599F7),
  };

  static final List<ChemicalElement> allElements = [
    // ================= PERÍODO 1 =================
    ChemicalElement(
        atomicNumber: 1,
        symbol: 'H',
        name: 'Hydrogen',
        namePt: 'Hidrogênio',
        period: 1,
        group: 1,
        color: const Color(0xFF4DABF7),
        category: 'nao_metais',
        atomicMass: '1.008',
        state: 'Gás',
        description:
            'Elemento mais abundante do universo. Essencial para a água e a vida.'),
    ChemicalElement(
        atomicNumber: 2,
        symbol: 'He',
        name: 'Helium',
        namePt: 'Hélio',
        period: 1,
        group: 18,
        color: const Color(0xFFFF6EC7),
        category: 'gases_nobres',
        atomicMass: '4.0026',
        state: 'Gás',
        description:
            'Gás nobre leve, inerte, usado em balões e resfriamento de supercondutores.'),

    // ================= PERÍODO 2 =================
    ChemicalElement(
        atomicNumber: 3,
        symbol: 'Li',
        name: 'Lithium',
        namePt: 'Lítio',
        period: 2,
        group: 1,
        color: const Color(0xFFFFA94D),
        category: 'metais_alcalinos',
        atomicMass: '6.94',
        state: 'Sólido',
        description:
            'Metal alcalino mais leve, amplamente utilizado em baterias recarregáveis.'),
    ChemicalElement(
        atomicNumber: 4,
        symbol: 'Be',
        name: 'Beryllium',
        namePt: 'Berílio',
        period: 2,
        group: 2,
        color: const Color(0xFFFFD43B),
        category: 'metais_alcalino_terrosos',
        atomicMass: '9.0122',
        state: 'Sólido',
        description:
            'Metal resistente e leve, usado em componentes aeroespaciais e relógios.'),
    ChemicalElement(
        atomicNumber: 5,
        symbol: 'B',
        name: 'Boron',
        namePt: 'Boro',
        period: 2,
        group: 13,
        color: const Color(0xFFA9E34D),
        category: 'semimetais',
        atomicMass: '10.81',
        state: 'Sólido',
        description:
            'Semimetal usado em vidros borossilicato (Pyrex) e semicondutores.'),
    ChemicalElement(
        atomicNumber: 6,
        symbol: 'C',
        name: 'Carbon',
        namePt: 'Carbono',
        period: 2,
        group: 14,
        color: const Color(0xFF4DABF7),
        category: 'nao_metais',
        atomicMass: '12.011',
        state: 'Sólido',
        description:
            'Base da química orgânica e de todas as formas de vida conhecidas.'),
    ChemicalElement(
        atomicNumber: 7,
        symbol: 'N',
        name: 'Nitrogen',
        namePt: 'Nitrogênio',
        period: 2,
        group: 15,
        color: const Color(0xFF4DABF7),
        category: 'nao_metais',
        atomicMass: '14.007',
        state: 'Gás',
        description: 'Compõe cerca de 78% da atmosfera terrestre.'),
    ChemicalElement(
        atomicNumber: 8,
        symbol: 'O',
        name: 'Oxygen',
        namePt: 'Oxigênio',
        period: 2,
        group: 16,
        color: const Color(0xFF4DABF7),
        category: 'nao_metais',
        atomicMass: '15.999',
        state: 'Gás',
        description:
            'Essencial para a respiração da maioria dos seres vivos e combustão.'),
    ChemicalElement(
        atomicNumber: 9,
        symbol: 'F',
        name: 'Fluorine',
        namePt: 'Flúor',
        period: 2,
        group: 17,
        color: const Color(0xFFFF6B6B),
        category: 'halogenios',
        atomicMass: '18.998',
        state: 'Gás',
        description:
            'Halogênio altamente reativo, presente em cremes dentais como fluoreto.'),
    ChemicalElement(
        atomicNumber: 10,
        symbol: 'Ne',
        name: 'Neon',
        namePt: 'Neônio',
        period: 2,
        group: 18,
        color: const Color(0xFFFF6EC7),
        category: 'gases_nobres',
        atomicMass: '20.180',
        state: 'Gás',
        description:
            'Gás nobre que emite brilho avermelhado em letreiros luminosos.'),

    // ================= PERÍODO 3 =================
    ChemicalElement(
        atomicNumber: 11,
        symbol: 'Na',
        name: 'Sodium',
        namePt: 'Sódio',
        period: 3,
        group: 1,
        color: const Color(0xFFFFA94D),
        category: 'metais_alcalinos',
        atomicMass: '22.990',
        state: 'Sólido',
        description:
            'Metal alcalino macio, componente principal do sal de cozinha (NaCl).'),
    ChemicalElement(
        atomicNumber: 12,
        symbol: 'Mg',
        name: 'Magnesium',
        namePt: 'Magnésio',
        period: 3,
        group: 2,
        color: const Color(0xFFFFD43B),
        category: 'metais_alcalino_terrosos',
        atomicMass: '24.305',
        state: 'Sólido',
        description:
            'Metal leve essencial para a fotossíntese (clorofila) e estrutura óssea.'),
    ChemicalElement(
        atomicNumber: 13,
        symbol: 'Al',
        name: 'Aluminium',
        namePt: 'Alumínio',
        period: 3,
        group: 13,
        color: const Color(0xFF74C0FC),
        category: 'metais_representativos',
        atomicMass: '26.982',
        state: 'Sólido',
        description:
            'Metal leve e inoxidável, amplamente usado em latas e aviação.'),
    ChemicalElement(
        atomicNumber: 14,
        symbol: 'Si',
        name: 'Silicon',
        namePt: 'Silício',
        period: 3,
        group: 14,
        color: const Color(0xFFA9E34D),
        category: 'semimetais',
        atomicMass: '28.085',
        state: 'Sólido',
        description:
            'Base da indústria eletrônica e microchips no Vale do Silício.'),
    ChemicalElement(
        atomicNumber: 15,
        symbol: 'P',
        name: 'Phosphorus',
        namePt: 'Fósforo',
        period: 3,
        group: 15,
        color: const Color(0xFF4DABF7),
        category: 'nao_metais',
        atomicMass: '30.974',
        state: 'Sólido',
        description:
            'Fundamental no DNA, RNA e no ATP para transferência de energia nas células.'),
    ChemicalElement(
        atomicNumber: 16,
        symbol: 'S',
        name: 'Sulfur',
        namePt: 'Enxofre',
        period: 3,
        group: 16,
        color: const Color(0xFF4DABF7),
        category: 'nao_metais',
        atomicMass: '32.06',
        state: 'Sólido',
        description:
            'Elemento amarelo usado na vulcanização da borracha e produção de ácido sulfúrico.'),
    ChemicalElement(
        atomicNumber: 17,
        symbol: 'Cl',
        name: 'Chlorine',
        namePt: 'Cloro',
        period: 3,
        group: 17,
        color: const Color(0xFFFF6B6B),
        category: 'halogenios',
        atomicMass: '35.45',
        state: 'Gás',
        description:
            'Halogênio desinfetante usado no tratamento de água e piscinas.'),
    ChemicalElement(
        atomicNumber: 18,
        symbol: 'Ar',
        name: 'Argon',
        namePt: 'Argônio',
        period: 3,
        group: 18,
        color: const Color(0xFFFF6EC7),
        category: 'gases_nobres',
        atomicMass: '39.948',
        state: 'Gás',
        description:
            'Gás inerte comum na atmosfera, usado em lâmpadas incandescentes e soldagem.'),

    // ================= PERÍODO 4 =================
    ChemicalElement(
        atomicNumber: 19,
        symbol: 'K',
        name: 'Potassium',
        namePt: 'Potássio',
        period: 4,
        group: 1,
        color: const Color(0xFFFFA94D),
        category: 'metais_alcalinos',
        atomicMass: '39.098',
        state: 'Sólido',
        description:
            'Nutriente essencial para impulsos nervosos e contração muscular.'),
    ChemicalElement(
        atomicNumber: 20,
        symbol: 'Ca',
        name: 'Calcium',
        namePt: 'Cálcio',
        period: 4,
        group: 2,
        color: const Color(0xFFFFD43B),
        category: 'metais_alcalino_terrosos',
        atomicMass: '40.078',
        state: 'Sólido',
        description:
            'Principal mineral de ossos, dentes e conchas de moluscos.'),
    ChemicalElement(
        atomicNumber: 21,
        symbol: 'Sc',
        name: 'Scandium',
        namePt: 'Escândio',
        period: 4,
        group: 3,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '44.956',
        state: 'Sólido',
        description:
            'Usado em ligas de alumínio para equipamentos esportivos e aeronaves.'),
    ChemicalElement(
        atomicNumber: 22,
        symbol: 'Ti',
        name: 'Titanium',
        namePt: 'Titânio',
        period: 4,
        group: 4,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '47.867',
        state: 'Sólido',
        description:
            'Metal forte, leve e altamente biocompatível usado em próteses médicas.'),
    ChemicalElement(
        atomicNumber: 23,
        symbol: 'V',
        name: 'Vanadium',
        namePt: 'Vanádio',
        period: 4,
        group: 5,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '50.942',
        state: 'Sólido',
        description:
            'Usado para reforçar ligas de aço em ferramentas e mola de automóveis.'),
    ChemicalElement(
        atomicNumber: 24,
        symbol: 'Cr',
        name: 'Chromium',
        namePt: 'Cromo',
        period: 4,
        group: 6,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '51.996',
        state: 'Sólido',
        description:
            'Proporciona brilho e resistência à corrosão no aço inoxidável.'),
    ChemicalElement(
        atomicNumber: 25,
        symbol: 'Mn',
        name: 'Manganese',
        namePt: 'Manganês',
        period: 4,
        group: 7,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '54.938',
        state: 'Sólido',
        description: 'Elemento essencial para a produção industrial de aço.'),
    ChemicalElement(
        atomicNumber: 26,
        symbol: 'Fe',
        name: 'Iron',
        namePt: 'Ferro',
        period: 4,
        group: 8,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '55.845',
        state: 'Sólido',
        description:
            'Metal mais utilizado no mundo, essencial no transporte de oxigênio na hemoglobina.'),
    ChemicalElement(
        atomicNumber: 27,
        symbol: 'Co',
        name: 'Cobalt',
        namePt: 'Cobalto',
        period: 4,
        group: 9,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '58.933',
        state: 'Sólido',
        description:
            'Usado em ímãs fortes e baterias de íon-lítio para veículos elétricos.'),
    ChemicalElement(
        atomicNumber: 28,
        symbol: 'Ni',
        name: 'Nickel',
        namePt: 'Níquel',
        period: 4,
        group: 10,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '58.693',
        state: 'Sólido',
        description: 'Usado em moedas, revestimentos protetores e baterias.'),
    ChemicalElement(
        atomicNumber: 29,
        symbol: 'Cu',
        name: 'Copper',
        namePt: 'Cobre',
        period: 4,
        group: 11,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '63.546',
        state: 'Sólido',
        description:
            'Excelente condutor térmico e elétrico, usado em fiação elétrica.'),
    ChemicalElement(
        atomicNumber: 30,
        symbol: 'Zn',
        name: 'Zinc',
        namePt: 'Zinco',
        period: 4,
        group: 12,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '65.38',
        state: 'Sólido',
        description:
            'Usado na galvanização do aço para evitar ferrugem e em suplementos.'),
    ChemicalElement(
        atomicNumber: 31,
        symbol: 'Ga',
        name: 'Gallium',
        namePt: 'Gálio',
        period: 4,
        group: 13,
        color: const Color(0xFF74C0FC),
        category: 'metais_representativos',
        atomicMass: '69.723',
        state: 'Sólido',
        description:
            'Derrete na temperatura da mão humana; usado em LEDs e circuitos.'),
    ChemicalElement(
        atomicNumber: 32,
        symbol: 'Ge',
        name: 'Germanium',
        namePt: 'Germânio',
        period: 4,
        group: 14,
        color: const Color(0xFFA9E34D),
        category: 'semimetais',
        atomicMass: '72.630',
        state: 'Sólido',
        description:
            'Semimetal usado em óptica infravermelha e lentes de câmeras.'),
    ChemicalElement(
        atomicNumber: 33,
        symbol: 'As',
        name: 'Arsenic',
        namePt: 'Arsênio',
        period: 4,
        group: 15,
        color: const Color(0xFFA9E34D),
        category: 'semimetais',
        atomicMass: '74.922',
        state: 'Sólido',
        description:
            'Conhecido historicamente por sua toxicidade e usado em semicondutores.'),
    ChemicalElement(
        atomicNumber: 34,
        symbol: 'Se',
        name: 'Selenium',
        namePt: 'Selênio',
        period: 4,
        group: 16,
        color: const Color(0xFF4DABF7),
        category: 'nao_metais',
        atomicMass: '78.971',
        state: 'Sólido',
        description:
            'Usado em células fotovoltaicas, fotocopiadoras e como suplemento.'),
    ChemicalElement(
        atomicNumber: 35,
        symbol: 'Br',
        name: 'Bromine',
        namePt: 'Bromo',
        period: 4,
        group: 17,
        color: const Color(0xFFFF6B6B),
        category: 'halogenios',
        atomicMass: '79.904',
        state: 'Líquido',
        description:
            'Único não-metal líquido à temperatura ambiente, com odor forte.'),
    ChemicalElement(
        atomicNumber: 36,
        symbol: 'Kr',
        name: 'Krypton',
        namePt: 'Criptônio',
        period: 4,
        group: 18,
        color: const Color(0xFFFF6EC7),
        category: 'gases_nobres',
        atomicMass: '83.798',
        state: 'Gás',
        description:
            'Gás nobre usado em flashes fotográficos de alta velocidade e lasers.'),

    // ================= PERÍODO 5 =================
    ChemicalElement(
        atomicNumber: 37,
        symbol: 'Rb',
        name: 'Rubidium',
        namePt: 'Rubídio',
        period: 5,
        group: 1,
        color: const Color(0xFFFFA94D),
        category: 'metais_alcalinos',
        atomicMass: '85.468',
        state: 'Sólido',
        description:
            'Metal alcalino altamente reativo que queima espontaneamente no ar.'),
    ChemicalElement(
        atomicNumber: 38,
        symbol: 'Sr',
        name: 'Strontium',
        namePt: 'Estrôncio',
        period: 5,
        group: 2,
        color: const Color(0xFFFFD43B),
        category: 'metais_alcalino_terrosos',
        atomicMass: '87.62',
        state: 'Sólido',
        description:
            'Confere a cor vermelha brilhante aos fogos de artifício.'),
    ChemicalElement(
        atomicNumber: 39,
        symbol: 'Y',
        name: 'Yttrium',
        namePt: 'Ítrio',
        period: 5,
        group: 3,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '88.906',
        state: 'Sólido',
        description:
            'Usado na fabricação de LEDs brancos e supercondutores de alta temperatura.'),
    ChemicalElement(
        atomicNumber: 40,
        symbol: 'Zr',
        name: 'Zirconium',
        namePt: 'Zircônio',
        period: 5,
        group: 4,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '91.224',
        state: 'Sólido',
        description:
            'Resistente à corrosão, usado em revestimento de reatores nucleares.'),
    ChemicalElement(
        atomicNumber: 41,
        symbol: 'Nb',
        name: 'Niobium',
        namePt: 'Nióbio',
        period: 5,
        group: 5,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '92.906',
        state: 'Sólido',
        description:
            'Utilizado em ligas metálicas especiais para turbinas e jatos. O Brasil detém a maior reserva.'),
    ChemicalElement(
        atomicNumber: 42,
        symbol: 'Mo',
        name: 'Molybdenum',
        namePt: 'Molibdênio',
        period: 5,
        group: 6,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '95.95',
        state: 'Sólido',
        description:
            'Metal com alto ponto de fusão, usado em aços de alta resistência.'),
    ChemicalElement(
        atomicNumber: 43,
        symbol: 'Tc',
        name: 'Technetium',
        namePt: 'Tecnécio',
        period: 5,
        group: 7,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '98',
        state: 'Sólido',
        description:
            'Primeiro elemento produzido artificialmente; usado em medicina nuclear.'),
    ChemicalElement(
        atomicNumber: 44,
        symbol: 'Ru',
        name: 'Ruthenium',
        namePt: 'Rutênio',
        period: 5,
        group: 8,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '101.07',
        state: 'Sólido',
        description:
            'Metal raro do grupo da platina usado em contatos elétricos.'),
    ChemicalElement(
        atomicNumber: 45,
        symbol: 'Rh',
        name: 'Rhodium',
        namePt: 'Ródio',
        period: 5,
        group: 9,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '102.91',
        state: 'Sólido',
        description:
            'Um dos metais mais valiosos do mundo, usado em catalisadores automotivos.'),
    ChemicalElement(
        atomicNumber: 46,
        symbol: 'Pd',
        name: 'Palladium',
        namePt: 'Paládio',
        period: 5,
        group: 10,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '106.42',
        state: 'Sólido',
        description:
            'Absorve grandes quantidades de hidrogênio; usado em joalheria e exaustores.'),
    ChemicalElement(
        atomicNumber: 47,
        symbol: 'Ag',
        name: 'Silver',
        namePt: 'Prata',
        period: 5,
        group: 11,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '107.87',
        state: 'Sólido',
        description:
            'Metal precioso com a maior condutividade elétrica e térmica entre todos os metais.'),
    ChemicalElement(
        atomicNumber: 48,
        symbol: 'Cd',
        name: 'Cadmium',
        namePt: 'Cádmio',
        period: 5,
        group: 12,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '112.41',
        state: 'Sólido',
        description:
            'Metal tóxico usado em baterias recarregáveis de Níquel-Cádmio.'),
    ChemicalElement(
        atomicNumber: 49,
        symbol: 'In',
        name: 'Indium',
        namePt: 'Índio',
        period: 5,
        group: 13,
        color: const Color(0xFF74C0FC),
        category: 'metais_representativos',
        atomicMass: '114.82',
        state: 'Sólido',
        description:
            'Usado na forma de Óxido de Índio-Estanho (ITO) para telas sensíveis ao toque (touchscreen).'),
    ChemicalElement(
        atomicNumber: 50,
        symbol: 'Sn',
        name: 'Tin',
        namePt: 'Estanho',
        period: 5,
        group: 14,
        color: const Color(0xFF74C0FC),
        category: 'metais_representativos',
        atomicMass: '118.71',
        state: 'Sólido',
        description: 'Componente da liga de bronze e da solda eletrônica.'),
    ChemicalElement(
        atomicNumber: 51,
        symbol: 'Sb',
        name: 'Antimony',
        namePt: 'Antimônio',
        period: 5,
        group: 15,
        color: const Color(0xFFA9E34D),
        category: 'semimetais',
        atomicMass: '121.76',
        state: 'Sólido',
        description:
            'Semimetal usado como retardante de chamas e em baterias.'),
    ChemicalElement(
        atomicNumber: 52,
        symbol: 'Te',
        name: 'Tellurium',
        namePt: 'Telúrio',
        period: 5,
        group: 16,
        color: const Color(0xFFA9E34D),
        category: 'semimetais',
        atomicMass: '127.60',
        state: 'Sólido',
        description:
            'Semimetal raro usado para melhorar a usinabilidade do aço e em painéis solares.'),
    ChemicalElement(
        atomicNumber: 53,
        symbol: 'I',
        name: 'Iodine',
        namePt: 'Iodo',
        period: 5,
        group: 17,
        color: const Color(0xFFFF6B6B),
        category: 'halogenios',
        atomicMass: '126.90',
        state: 'Sólido',
        description:
            'Halogênio violeta essencial para o correto funcionamento da glândula tireóide.'),
    ChemicalElement(
        atomicNumber: 54,
        symbol: 'Xe',
        name: 'Xenon',
        namePt: 'Xenônio',
        period: 5,
        group: 18,
        color: const Color(0xFFFF6EC7),
        category: 'gases_nobres',
        atomicMass: '131.29',
        state: 'Gás',
        description:
            'Gás nobre usado em lâmpadas de farol automotivo e propulsores de íons de satélites.'),

    // ================= PERÍODO 6 =================
    ChemicalElement(
        atomicNumber: 55,
        symbol: 'Cs',
        name: 'Cesium',
        namePt: 'Césio',
        period: 6,
        group: 1,
        color: const Color(0xFFFFA94D),
        category: 'metais_alcalinos',
        atomicMass: '132.91',
        state: 'Sólido',
        description:
            'Usado na definição do segundo no Sistema Internacional por relógios atômicos ultra-precisos.'),
    ChemicalElement(
        atomicNumber: 56,
        symbol: 'Ba',
        name: 'Barium',
        namePt: 'Bário',
        period: 6,
        group: 2,
        color: const Color(0xFFFFD43B),
        category: 'metais_alcalino_terrosos',
        atomicMass: '137.33',
        state: 'Sólido',
        description:
            'Usado como contraste em exames de radiologia gastrointestinal.'),
    ChemicalElement(
        atomicNumber: 72,
        symbol: 'Hf',
        name: 'Hafnium',
        namePt: 'Háfnio',
        period: 6,
        group: 4,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '178.49',
        state: 'Sólido',
        description:
            'Absorve nêutrons; usado nas barras de controle de submarinos nucleares.'),
    ChemicalElement(
        atomicNumber: 73,
        symbol: 'Ta',
        name: 'Tantalum',
        namePt: 'Tântalo',
        period: 6,
        group: 5,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '180.95',
        state: 'Sólido',
        description:
            'Usado em capacitores de alto desempenho em telefones celulares.'),
    ChemicalElement(
        atomicNumber: 74,
        symbol: 'W',
        name: 'Tungsten',
        namePt: 'Tungstênio',
        period: 6,
        group: 6,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '183.84',
        state: 'Sólido',
        description: 'Elemento metálico com o maior ponto de fusão (3422 °C).'),
    ChemicalElement(
        atomicNumber: 75,
        symbol: 'Re',
        name: 'Rhenium',
        namePt: 'Rênio',
        period: 6,
        group: 7,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '186.21',
        state: 'Sólido',
        description:
            'Usado em superligas para turbinas de jatos sob altas temperaturas.'),
    ChemicalElement(
        atomicNumber: 76,
        symbol: 'Os',
        name: 'Osmium',
        namePt: 'Ósmio',
        period: 6,
        group: 8,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '190.23',
        state: 'Sólido',
        description: 'Elemento natural mais denso que existe (22,59 g/cm³).'),
    ChemicalElement(
        atomicNumber: 77,
        symbol: 'Ir',
        name: 'Iridium',
        namePt: 'Irídio',
        period: 6,
        group: 9,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '192.22',
        state: 'Sólido',
        description:
            'Metal mais resistente à corrosão; associado ao impacto do meteoro dos dinossauros.'),
    ChemicalElement(
        atomicNumber: 78,
        symbol: 'Pt',
        name: 'Platinum',
        namePt: 'Platina',
        period: 6,
        group: 10,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '195.08',
        state: 'Sólido',
        description:
            'Metal nobre usado em joalheria finíssima e catalisadores industriais.'),
    ChemicalElement(
        atomicNumber: 79,
        symbol: 'Au',
        name: 'Gold',
        namePt: 'Ouro',
        period: 6,
        group: 11,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '196.97',
        state: 'Sólido',
        description:
            'Metal precioso inalterável, símbolo de riqueza e excelente condutor em eletrônica.'),
    ChemicalElement(
        atomicNumber: 80,
        symbol: 'Hg',
        name: 'Mercury',
        namePt: 'Mercúrio',
        period: 6,
        group: 12,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '200.59',
        state: 'Líquido',
        description:
            'Único metal líquido à temperatura ambiente; usado em termômetros antigos.'),
    ChemicalElement(
        atomicNumber: 81,
        symbol: 'Tl',
        name: 'Thallium',
        namePt: 'Tálio',
        period: 6,
        group: 13,
        color: const Color(0xFF74C0FC),
        category: 'metais_representativos',
        atomicMass: '204.38',
        state: 'Sólido',
        description:
            'Metal extremamente tóxico usado no passado como veneno e em detectores de radiação.'),
    ChemicalElement(
        atomicNumber: 82,
        symbol: 'Pb',
        name: 'Lead',
        namePt: 'Chumbo',
        period: 6,
        group: 14,
        color: const Color(0xFF74C0FC),
        category: 'metais_representativos',
        atomicMass: '207.2',
        state: 'Sólido',
        description:
            'Metal pesado e denso usado para blindagem de radiação X e em baterias automotivas.'),
    ChemicalElement(
        atomicNumber: 83,
        symbol: 'Bi',
        name: 'Bismuth',
        namePt: 'Bismuto',
        period: 6,
        group: 15,
        color: const Color(0xFF74C0FC),
        category: 'metais_representativos',
        atomicMass: '208.98',
        state: 'Sólido',
        description:
            'Metal cristalino com reflexos iridescentes, usado em medicamentos estomacais.'),
    ChemicalElement(
        atomicNumber: 84,
        symbol: 'Po',
        name: 'Polonium',
        namePt: 'Polônio',
        period: 6,
        group: 16,
        color: const Color(0xFFA9E34D),
        category: 'semimetais',
        atomicMass: '209',
        state: 'Sólido',
        description:
            'Descoberto por Marie Curie e nomeado em homenagem à sua terra natal, a Polônia.'),
    ChemicalElement(
        atomicNumber: 85,
        symbol: 'At',
        name: 'Astatine',
        namePt: 'Astato',
        period: 6,
        group: 17,
        color: const Color(0xFFFF6B6B),
        category: 'halogenios',
        atomicMass: '210',
        state: 'Sólido',
        description:
            'Elemento natural mais raro na crosta terrestre; altamente radioativo.'),
    ChemicalElement(
        atomicNumber: 86,
        symbol: 'Rn',
        name: 'Radon',
        namePt: 'Radônio',
        period: 6,
        group: 18,
        color: const Color(0xFFFF6EC7),
        category: 'gases_nobres',
        atomicMass: '222',
        state: 'Gás',
        description:
            'Gás nobre radioativo proveniente do decaimento do rádio no solo.'),

    // ================= PERÍODO 7 =================
    ChemicalElement(
        atomicNumber: 87,
        symbol: 'Fr',
        name: 'Francium',
        namePt: 'Frâncio',
        period: 7,
        group: 1,
        color: const Color(0xFFFFA94D),
        category: 'metais_alcalinos',
        atomicMass: '223',
        state: 'Sólido',
        description: 'Metal alcalino extremamente instável e radioativo.'),
    ChemicalElement(
        atomicNumber: 88,
        symbol: 'Ra',
        name: 'Radium',
        namePt: 'Rádio',
        period: 7,
        group: 2,
        color: const Color(0xFFFFD43B),
        category: 'metais_alcalino_terrosos',
        atomicMass: '226',
        state: 'Sólido',
        description:
            'Elemento luminescente radioativo descoberto pelo casal Curie.'),
    ChemicalElement(
        atomicNumber: 104,
        symbol: 'Rf',
        name: 'Rutherfordium',
        namePt: 'Rutherfórdio',
        period: 7,
        group: 4,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '267',
        state: 'Sintético',
        description:
            'Elemento sintético superpesado batizado em honra a Ernest Rutherford.'),
    ChemicalElement(
        atomicNumber: 105,
        symbol: 'Db',
        name: 'Dubnium',
        namePt: 'Dúbnio',
        period: 7,
        group: 5,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '268',
        state: 'Sintético',
        description: 'Sintetizado na cidade de Dubna, na Rússia.'),
    ChemicalElement(
        atomicNumber: 106,
        symbol: 'Sg',
        name: 'Seaborgium',
        namePt: 'Seabórgio',
        period: 7,
        group: 6,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '269',
        state: 'Sintético',
        description: 'Nomeado em homenagem a Glenn T. Seaborg.'),
    ChemicalElement(
        atomicNumber: 107,
        symbol: 'Bh',
        name: 'Bohrium',
        namePt: 'Bóhrio',
        period: 7,
        group: 7,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '270',
        state: 'Sintético',
        description: 'Nomeado em homenagem ao físico Niels Bohr.'),
    ChemicalElement(
        atomicNumber: 108,
        symbol: 'Hs',
        name: 'Hassium',
        namePt: 'Hássio',
        period: 7,
        group: 8,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '277',
        state: 'Sintético',
        description:
            'Elemento sintético cujo nome deriva de Hesse, estado alemão.'),
    ChemicalElement(
        atomicNumber: 109,
        symbol: 'Mt',
        name: 'Meitnerium',
        namePt: 'Meitnério',
        period: 7,
        group: 9,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '278',
        state: 'Sintético',
        description:
            'Homenagem à física Lise Meitner, co-descobridora da fissão nuclear.'),
    ChemicalElement(
        atomicNumber: 110,
        symbol: 'Ds',
        name: 'Darmstadtium',
        namePt: 'Darmstádio',
        period: 7,
        group: 10,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '281',
        state: 'Sintético',
        description: 'Sintetizado em Darmstadt, Alemanha.'),
    ChemicalElement(
        atomicNumber: 111,
        symbol: 'Rg',
        name: 'Roentgenium',
        namePt: 'Roentgênio',
        period: 7,
        group: 11,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '282',
        state: 'Sintético',
        description:
            'Nomeado em honra a Wilhelm Röntgen, descobridor dos Raios X.'),
    ChemicalElement(
        atomicNumber: 112,
        symbol: 'Cn',
        name: 'Copernicium',
        namePt: 'Copernício',
        period: 7,
        group: 12,
        color: const Color(0xFFFF922B),
        category: 'metais_transicao',
        atomicMass: '285',
        state: 'Sintético',
        description: 'Homenagem ao astrônomo Nicolaus Copernicus.'),
    ChemicalElement(
        atomicNumber: 113,
        symbol: 'Nh',
        name: 'Nihonium',
        namePt: 'Nihônio',
        period: 7,
        group: 13,
        color: const Color(0xFF74C0FC),
        category: 'metais_representativos',
        atomicMass: '286',
        state: 'Sintético',
        description: 'Primeiro elemento descoberto na Ásia (Japão / Nihon).'),
    ChemicalElement(
        atomicNumber: 114,
        symbol: 'Fl',
        name: 'Flerovium',
        namePt: 'Fleróvio',
        period: 7,
        group: 14,
        color: const Color(0xFF74C0FC),
        category: 'metais_representativos',
        atomicMass: '289',
        state: 'Sintético',
        description: 'Nomeado em honra ao laboratório Flerov na Rússia.'),
    ChemicalElement(
        atomicNumber: 115,
        symbol: 'Mc',
        name: 'Moscovium',
        namePt: 'Moscóvio',
        period: 7,
        group: 15,
        color: const Color(0xFF74C0FC),
        category: 'metais_representativos',
        atomicMass: '290',
        state: 'Sintético',
        description:
            'Sintetizado em cooperação entre cientistas russos e norte-americanos.'),
    ChemicalElement(
        atomicNumber: 116,
        symbol: 'Lv',
        name: 'Livermorium',
        namePt: 'Livermório',
        period: 7,
        group: 16,
        color: const Color(0xFF74C0FC),
        category: 'metais_representativos',
        atomicMass: '293',
        state: 'Sintético',
        description: 'Homenagem ao Laboratório Nacional Lawrence Livermore.'),
    ChemicalElement(
        atomicNumber: 117,
        symbol: 'Ts',
        name: 'Tennessine',
        namePt: 'Tennessino',
        period: 7,
        group: 17,
        color: const Color(0xFFFF6B6B),
        category: 'halogenios',
        atomicMass: '294',
        state: 'Sintético',
        description:
            'Halogênio sintético superpesado batizado em homenagem ao estado do Tennessee.'),
    ChemicalElement(
        atomicNumber: 118,
        symbol: 'Og',
        name: 'Oganesson',
        namePt: 'Oganesson',
        period: 7,
        group: 18,
        color: const Color(0xFFFF6EC7),
        category: 'gases_nobres',
        atomicMass: '294',
        state: 'Sintético',
        description:
            'Gás nobre sintético mais pesado da tabela periódica, homenageando Yuri Oganessian.'),

    // ================= PERÍODO 8 (Lantanídeos) =================
    ChemicalElement(
        atomicNumber: 57,
        symbol: 'La',
        name: 'Lanthanum',
        namePt: 'Lantânio',
        period: 8,
        group: 4,
        color: const Color(0xFFFCC419),
        category: 'lantanideos',
        atomicMass: '138.91',
        state: 'Sólido',
        description:
            'Dá nome à série dos Lantanídeos; usado em pedras de isqueiro e lentes de câmera.'),
    ChemicalElement(
        atomicNumber: 58,
        symbol: 'Ce',
        name: 'Cerium',
        namePt: 'Cério',
        period: 8,
        group: 5,
        color: const Color(0xFFFCC419),
        category: 'lantanideos',
        atomicMass: '140.12',
        state: 'Sólido',
        description:
            'Lantanídeo mais abundante; usado em catalisadores e polimento de vidro.'),
    ChemicalElement(
        atomicNumber: 59,
        symbol: 'Pr',
        name: 'Praseodymium',
        namePt: 'Praseodímio',
        period: 8,
        group: 6,
        color: const Color(0xFFFCC419),
        category: 'lantanideos',
        atomicMass: '140.91',
        state: 'Sólido',
        description:
            'Confere a cor amarela intensa a vidros e esmaltes cerâmicos.'),
    ChemicalElement(
        atomicNumber: 60,
        symbol: 'Nd',
        name: 'Neodymium',
        namePt: 'Neodímio',
        period: 8,
        group: 7,
        color: const Color(0xFFFCC419),
        category: 'lantanideos',
        atomicMass: '144.24',
        state: 'Sólido',
        description:
            'Usado para fabricar os ímãs permanentes mais potentes conhecidos (Ímãs de Neodímio).'),
    ChemicalElement(
        atomicNumber: 61,
        symbol: 'Pm',
        name: 'Promethium',
        namePt: 'Promécio',
        period: 8,
        group: 8,
        color: const Color(0xFFFCC419),
        category: 'lantanideos',
        atomicMass: '145',
        state: 'Sólido',
        description:
            'Único lantanídeo radioativo; usado em tintas luminescentes e baterias atômicas.'),
    ChemicalElement(
        atomicNumber: 62,
        symbol: 'Sm',
        name: 'Samarium',
        namePt: 'Samário',
        period: 8,
        group: 9,
        color: const Color(0xFFFCC419),
        category: 'lantanideos',
        atomicMass: '150.36',
        state: 'Sólido',
        description:
            'Usado em ímãs resistentes a altas temperaturas e no tratamento de câncer ósseo.'),
    ChemicalElement(
        atomicNumber: 63,
        symbol: 'Eu',
        name: 'Europium',
        namePt: 'Európio',
        period: 8,
        group: 10,
        color: const Color(0xFFFCC419),
        category: 'lantanideos',
        atomicMass: '151.96',
        state: 'Sólido',
        description:
            'Dá o fósforo vermelho brilhante nas notas de Euro para evitar falsificação.'),
    ChemicalElement(
        atomicNumber: 64,
        symbol: 'Gd',
        name: 'Gadolinium',
        namePt: 'Gadolínio',
        period: 8,
        group: 11,
        color: const Color(0xFFFCC419),
        category: 'lantanideos',
        atomicMass: '157.25',
        state: 'Sólido',
        description:
            'Utilizado como agente de contraste intravenoso em Ressonância Magnética.'),
    ChemicalElement(
        atomicNumber: 65,
        symbol: 'Tb',
        name: 'Terbium',
        namePt: 'Térbio',
        period: 8,
        group: 12,
        color: const Color(0xFFFCC419),
        category: 'lantanideos',
        atomicMass: '158.93',
        state: 'Sólido',
        description:
            'Emite luz verde em telas de exibição e lâmpadas fluorescentes.'),
    ChemicalElement(
        atomicNumber: 66,
        symbol: 'Dy',
        name: 'Dysprosium',
        namePt: 'Disprósio',
        period: 8,
        group: 13,
        color: const Color(0xFFFCC419),
        category: 'lantanideos',
        atomicMass: '162.50',
        state: 'Sólido',
        description:
            'Alta suscetibilidade magnética; usado em discos rígidos e ímãs de motores.'),
    ChemicalElement(
        atomicNumber: 67,
        symbol: 'Ho',
        name: 'Holmium',
        namePt: 'Hólmio',
        period: 8,
        group: 14,
        color: const Color(0xFFFCC419),
        category: 'lantanideos',
        atomicMass: '164.93',
        state: 'Sólido',
        description:
            'Possui o maior momento magnético de todos os elementos naturais.'),
    ChemicalElement(
        atomicNumber: 68,
        symbol: 'Er',
        name: 'Erbium',
        namePt: 'Érbio',
        period: 8,
        group: 15,
        color: const Color(0xFFFCC419),
        category: 'lantanideos',
        atomicMass: '167.26',
        state: 'Sólido',
        description:
            'Usado como amplificador óptico em cabos de fibra óptica de longa distância.'),
    ChemicalElement(
        atomicNumber: 69,
        symbol: 'Tm',
        name: 'Thulium',
        namePt: 'Túlio',
        period: 8,
        group: 16,
        color: const Color(0xFFFCC419),
        category: 'lantanideos',
        atomicMass: '168.93',
        state: 'Sólido',
        description:
            'Lantanídeo mais raro; usado em fontes portáteis de Raio-X.'),
    ChemicalElement(
        atomicNumber: 70,
        symbol: 'Yb',
        name: 'Ytterbium',
        namePt: 'Itérbio',
        period: 8,
        group: 17,
        color: const Color(0xFFFCC419),
        category: 'lantanideos',
        atomicMass: '173.05',
        state: 'Sólido',
        description:
            'Usado em relógios atômicos ultrassensíveis e sensores de estresse.'),
    ChemicalElement(
        atomicNumber: 71,
        symbol: 'Lu',
        name: 'Lutetium',
        namePt: 'Lutécio',
        period: 8,
        group: 18,
        color: const Color(0xFFFCC419),
        category: 'lantanideos',
        atomicMass: '174.97',
        state: 'Sólido',
        description: 'Usado em tomógrafos PET na medicina diagnóstica.'),

    // ================= PERÍODO 9 (Actinídeos) =================
    ChemicalElement(
        atomicNumber: 89,
        symbol: 'Ac',
        name: 'Actinium',
        namePt: 'Actínio',
        period: 9,
        group: 4,
        color: const Color(0xFFE599F7),
        category: 'actinideos',
        atomicMass: '227',
        state: 'Sólido',
        description:
            'Dá nome aos Actinídeos; emite intensa radiação azul no escuro.'),
    ChemicalElement(
        atomicNumber: 90,
        symbol: 'Th',
        name: 'Thorium',
        namePt: 'Tório',
        period: 9,
        group: 5,
        color: const Color(0xFFE599F7),
        category: 'actinideos',
        atomicMass: '232.04',
        state: 'Sólido',
        description:
            'Combustível nuclear alternativo ao urânio, mais limpo e abundante.'),
    ChemicalElement(
        atomicNumber: 91,
        symbol: 'Pa',
        name: 'Protactinium',
        namePt: 'Protactínio',
        period: 9,
        group: 6,
        color: const Color(0xFFE599F7),
        category: 'actinideos',
        atomicMass: '231.04',
        state: 'Sólido',
        description:
            'Elemento radioativo denso e raro proveniente da desintegração do urânio.'),
    ChemicalElement(
        atomicNumber: 92,
        symbol: 'U',
        name: 'Uranium',
        namePt: 'Urânio',
        period: 9,
        group: 7,
        color: const Color(0xFFE599F7),
        category: 'actinideos',
        atomicMass: '238.03',
        state: 'Sólido',
        description:
            'Principal elemento fissil usado na geração de energia em usinas nucleares.'),
    ChemicalElement(
        atomicNumber: 93,
        symbol: 'Np',
        name: 'Neptunium',
        namePt: 'Netúnio',
        period: 9,
        group: 8,
        color: const Color(0xFFE599F7),
        category: 'actinideos',
        atomicMass: '237',
        state: 'Sólido',
        description:
            'Primeiro elemento transurânico sintetizado por bombardeamento de nêutrons.'),
    ChemicalElement(
        atomicNumber: 94,
        symbol: 'Pu',
        name: 'Plutonium',
        namePt: 'Plutônio',
        period: 9,
        group: 9,
        color: const Color(0xFFE599F7),
        category: 'actinideos',
        atomicMass: '244',
        state: 'Sólido',
        description:
            'Elemento fissil usado em armas nucleares e geradores termoelétricos de sondas espaciais.'),
    ChemicalElement(
        atomicNumber: 95,
        symbol: 'Am',
        name: 'Americium',
        namePt: 'Amerício',
        period: 9,
        group: 10,
        color: const Color(0xFFE599F7),
        category: 'actinideos',
        atomicMass: '243',
        state: 'Sólido',
        description:
            'Elemento sintético presente em detectores de fumaça residenciais.'),
    ChemicalElement(
        atomicNumber: 96,
        symbol: 'Cm',
        name: 'Curium',
        namePt: 'Cúrio',
        period: 9,
        group: 11,
        color: const Color(0xFFE599F7),
        category: 'actinideos',
        atomicMass: '247',
        state: 'Sólido',
        description:
            'Usado para fornecer energia elétrica a missões espaciais distantes.'),
    ChemicalElement(
        atomicNumber: 97,
        symbol: 'Bk',
        name: 'Berkelium',
        namePt: 'Berquélio',
        period: 9,
        group: 12,
        color: const Color(0xFFE599F7),
        category: 'actinideos',
        atomicMass: '247',
        state: 'Sólido',
        description: 'Sintetizado na Universidade da Califórnia em Berkeley.'),
    ChemicalElement(
        atomicNumber: 98,
        symbol: 'Cf',
        name: 'Californium',
        namePt: 'Califórnio',
        period: 9,
        group: 13,
        color: const Color(0xFFE599F7),
        category: 'actinideos',
        atomicMass: '251',
        state: 'Sólido',
        description:
            'Forte emissor de nêutrons; usado na detecção de petróleo e ouro.'),
    ChemicalElement(
        atomicNumber: 99,
        symbol: 'Es',
        name: 'Einsteinium',
        namePt: 'Einstêinio',
        period: 9,
        group: 14,
        color: const Color(0xFFE599F7),
        category: 'actinideos',
        atomicMass: '252',
        state: 'Sólido',
        description:
            'Descoberto nos destroços do primeiro teste da bomba de hidrogênio; homenageia Albert Einstein.'),
    ChemicalElement(
        atomicNumber: 100,
        symbol: 'Fm',
        name: 'Fermium',
        namePt: 'Férmio',
        period: 9,
        group: 15,
        color: const Color(0xFFE599F7),
        category: 'actinideos',
        atomicMass: '257',
        state: 'Sólido',
        description: 'Homenageia o pioneiro da física nuclear Enrico Fermi.'),
    ChemicalElement(
        atomicNumber: 101,
        symbol: 'Md',
        name: 'Mendelevium',
        namePt: 'Mendelévio',
        period: 9,
        group: 16,
        color: const Color(0xFFE599F7),
        category: 'actinideos',
        atomicMass: '258',
        state: 'Sólido',
        description:
            'Homenageia Dmitri Mendeleev, o pai da Tabela Periódica moderna.'),
    ChemicalElement(
        atomicNumber: 102,
        symbol: 'No',
        name: 'Nobelium',
        namePt: 'Nobélio',
        period: 9,
        group: 17,
        color: const Color(0xFFE599F7),
        category: 'actinideos',
        atomicMass: '259',
        state: 'Sólido',
        description: 'Homenageia Alfred Nobel, criador do Prêmio Nobel.'),
    ChemicalElement(
        atomicNumber: 103,
        symbol: 'Lr',
        name: 'Lawrencium',
        namePt: 'Laurêncio',
        period: 9,
        group: 18,
        color: const Color(0xFFE599F7),
        category: 'actinideos',
        atomicMass: '266',
        state: 'Sólido',
        description: 'Homenageia Ernest Lawrence, inventor do ciclotron.'),
  ];

  static List<ChemicalElement> getLevelElements(int level) {
    switch (level) {
      case 1:
        // Nível 1: Gases Nobres (7 elementos)
        return allElements.where((e) => e.category == 'gases_nobres').toList();
      case 2:
        // Nível 2: Semimetais (7 elementos)
        return allElements.where((e) => e.category == 'semimetais').toList();
      case 3:
        // Nível 3: Metais Alcalinos e Alcalino-Terrosos (12 elementos)
        return allElements
            .where((e) =>
                e.category == 'metais_alcalinos' ||
                e.category == 'metais_alcalino_terrosos')
            .toList();
      case 4:
        // Nível 4: Halogênios e Não-Metais (13 elementos)
        return allElements
            .where(
                (e) => e.category == 'halogenios' || e.category == 'nao_metais')
            .toList();
      case 5:
        // Nível 5: Tabela Periódica Completa (118 elementos)
        return List.from(allElements);
      default:
        return allElements.where((e) => e.category == 'gases_nobres').toList();
    }
  }

  static String getLevelName(int level) {
    switch (level) {
      case 1:
        return 'Gases Nobres';
      case 2:
        return 'Semimetais';
      case 3:
        return 'Metais Alcalinos & Terrosos';
      case 4:
        return 'Halogênios & Não-Metais';
      case 5:
        return 'Tabela Periódica Completa';
      default:
        return 'Gases Nobres';
    }
  }

  static String getLevelDescription(int level) {
    switch (level) {
      case 1:
        return '7 elementos - Fácil';
      case 2:
        return '7 elementos - Médio';
      case 3:
        return '12 elementos - Médio-Avançado';
      case 4:
        return '13 elementos - Difícil';
      case 5:
        return '118 elementos - Mestre';
      default:
        return '7 elementos - Fácil';
    }
  }

  static int getTotalElements(int level) {
    return getLevelElements(level).length;
  }

  static List<ChemicalElement> searchElements(
      String query, String? categoryFilter) {
    return allElements.where((e) {
      final matchesQuery = query.isEmpty ||
          e.namePt.toLowerCase().contains(query.toLowerCase()) ||
          e.name.toLowerCase().contains(query.toLowerCase()) ||
          e.symbol.toLowerCase().contains(query.toLowerCase()) ||
          e.atomicNumber.toString() == query;

      final matchesCategory = categoryFilter == null ||
          categoryFilter == 'all' ||
          e.category == categoryFilter;

      return matchesQuery && matchesCategory;
    }).toList();
  }
}
