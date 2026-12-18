-- Le rituel funéraire des Annamites : étude d'ethnographie religieuse: 418 pages from https://archive.org/details/lerituelfunerair00dumo
-- Made by scripts/books/archive-org-to-csv.mjs. Paste into the Supabase SQL editor.
begin;
insert into public.books (name, translated_name, author, publish_date, url, language)
values ('Le rituel funéraire des Annamites : étude d''ethnographie religieuse', null, 'Dumoutier, Gustave, 1850-', '1904', 'https://archive.org/details/lerituelfunerair00dumo', 'fr')
on conflict (url) do nothing;
insert into public.book_pages (book_id, language, page_no, page_label, image_url, content, source, status, has_han)
select b.id, b.language, v.page_no, v.page_label, v.image_url, v.content, v.source, v.status, v.has_han
from public.books b, (values
(0, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n0.jpg', '', 'ocr', 'review', false),
(1, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n1.jpg', '/ SErl7 1!2f j

.DrvWoji Gi r 3 2'' T S

^St;^■tiou .D33', 'ocr', 'review', false),
(2, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n2.jpg', '', 'ocr', 'review', false),
(3, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n3.jpg', '', 'ocr', 'review', false),
(4, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n4.jpg', '', 'ocr', 'review', false),
(5, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n5.jpg', '', 'ocr', 'review', false),
(6, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n6.jpg', 'Digitized by the Internet Archive
in 2017 with funding from
Princeton Theological Seminary Library

https://archive.org/details/lerituelfunerairOOdumo', 'ocr', 'review', false),
(7, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n7.jpg', '', 'ocr', 'review', false),
(8, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n8.jpg', '0

LE

RITUEL FUNERAIRE

DES ANNAMITES', 'ocr', 'review', false),
(9, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n9.jpg', '', 'ocr', 'review', false),
(10, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n10.jpg', 'LE

r

DES ANNAMITES

ETUDE D’ETHNOGRAPHIE RELIGIEUSE

PAR

Gustave

''^UMOUTIER

Directeur de I’Enseignement au Tonkin, Membre non Residant du Coraite des Travaux
Historiques et Scientifiques, pres le Ministere de ITnstruction Publique

Laureat de la Societe de Geographie

HANOI

IMPKIMERIE TYPO-LITHOGHAPHIQUE F.-H. SCHNEIDEP.

1904', 'ocr', 'review', false),
(11, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n11.jpg', '', 'ocr', 'review', false),
(12, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n12.jpg', 'A Monsieur le Vicomte Eug6ne Melchior de VOGUE

BE l’academie FRANCAISE

Cher Meitre,

Yens evez le premier, 11 y a longtemips deja, annoTice
la puhlication de ces pages; veuillez en accepter la dedicace
avec V homtm^age de men respect.

Ha-noi, 1904.
(lusT.WE DUMOUTIEK.', 'ocr', 'review', false),
(13, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n13.jpg', '', 'ocr', 'review', false),
(14, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n14.jpg', 'I

Gravure frontispice du Rituel des trois Doctrines {Edition de Hci-noi) Le Bouddha, Confucius
el Cao-lse sont rennis sur un meme lotus.', 'ocr', 'review', false),
(15, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n15.jpg', '', 'ocr', 'review', false),
(16, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n16.jpg', 'AVANT-PROPOS

Dans les notes qne nons avons reunies sur rethnograplne religlense dos
Annamites, dont nons donnons aujonrd’hui line premiere parlic sous le liln''
de Rituel funeraire, nous nous sommes eflforce de nous ecarter de tout esiiril
dogmatique concernant le bouddhisme, le taoisme et le confucianisme, [)Our
no voir et no rctenir, en matiere religieuse, que les faits d’ordre puremeiit
etlniograpliique dont, depuis longteinps, nous suivons avec la plus grande
attention la manifestation chez les annamites du Tonkin.

L’observation nous a demontre qu’en Asie orientale, les prescriptions des
livres religieux et surtout des livres bouddbiques sont purement theoriques, et
ne sont jamais, dans la vie reelle, appliquees on suivies a la lettre ni jiar li''
people ignorant ni par les classes eclairees.

S’il est toujours facile de determiner Taffectation d’unedilice religieux, s’il est
pour le service des dilTerents cubes des categories bien trancbees de pretres on
d’ofliciants, il n’est rien ici, dans la pratique de la vie religieuse, qui jniisse
porter Tobservateur a differencier nettement les croyances du peiqde, et a eta-
blir autre cbose que des categories quantitatives. Le simple examen du mobilier
d’une pagode bouddbiqiie, la lecture des prieres, I’observation d’une certnnonie
taoique, suffisent pour convaincre que les diverses religions importees an
Tonkin se sont mutuellement emprunte leurs divinites respectives, de notables
parties de leurs rituels, et jusqu’a des formules de prieres.

Dans les pagodes bouddbiques, on voit troner les divinites stellaires du
taoisme aupres de la pure et impersonnelle image du bouddba. Dans les prieres
des taoi''steS;, au milieu des objurgations et des exorcismes, on entend invoquer
les esprits protecteurs du bouddbisme, les Devas, et la triade sacree do
Douddha-Dbarma-Sanga. Les sorciers, c’est-a-dire la seriedes dong, despbii-tbuy,
des doc-cu''o’c, des pretresses de ba-c6^ des zoocbiromanciens, des geomanciens,
des evocateurs du tigre, recitent des formules sanscrites empruntees aux livres
bouddbiques, concurremment avec les citations de Lao-tse. Enfin il n’est pas
d’austere philosopbe confucianiste qui ne s’empresse de recourir, dans les eve-
nements graves de la vie, a Tassistance du bonze, qui ne fasse des dons aux pa-
godes taoiques pour s’assurer la protection des genies, qui ne se conformc aux
instructions des geomanciens pour construire sa maison.

11 est cependant un livre tonkinois qui nous parait resumer Tetat religieux
du pays, c’est le Tam-gido-hinh ( H ^ ) ou Bituel des trois doctrines.

Il precede a lafois du bouddbisme par les rites et le sentiment eleve des prieres,

Rituel funeraire t', 'ocr', 'review', false),
(17, '2', 'https://archive.org/download/lerituelfunerair00dumo/page/n17.jpg', 'AVANT-PllOPOS

2

du taoisme par les pratiques de sorcellerie, les exorcismes, I’invocation des
diables, et du confucianisme par I’emprunl fait au philosoplie d’lin certain
nombre de ses formules, et de I’invocalion de son nom dans les ])rieres. Ce
rituel concilie toutes les croyances, rassure toules les consciences, el satisfail
loid, le monde, surtout les bonzes.

En nialierc de funerailles, ce sonl les prescriptions du Tam-giao qui .sont
observees. Nous ne voulons pas dire que le Gia-Ic soil abandonne, cbaque
famille possede un exemplaire de ce livre, (jui est accepte par tons comme le
code (hi c(ir(3monial domestique, le conseillei- des gens de bon ton ; mais comme
sa redaction est d’essence purement philosopbique, et qu’il n’y est question
ni du bouddba, ni des genies, ni des diables, ni des dragons, il ne saurait satis-
faire Fesprit eminemment superstitieux des Annamites, et ceux-ci, tout en sui-
vant dans la mesure du possible ses prescrijitions, les font concorder avec cedes
du Tam-giao en les agriimentant de tout ce qui, dans les pratiques taoiques et
dans les prieres bouddbiques, est de nature a I''assurer leur conscience exigeante
et timoree.

Au Tonkin, comme du reste dans tons les pays de civilisation chinoise, il est
deux cboses a considerer en matiere d’etlmologie : d’abord la loi (3crite, foil belle,
d’une moralit(3 irreprochable bien quTm pen enfantine, pure (Emanation des
oeuvres immortelles des anciens sages chinois, conserv(?e depuis des siecles sous
sa forme immuable, et dont on se sert pour former dans les (jcoles Fesprit et
le coeur des hommes; en second lieu, Fusage, que Fon subit partout, qui n’est
ecrit nude part, et qui dans la plupart des cas est tout le contraire de la loi.

Le Gia-le est la loi, le Tam-Giao est Fusage.

Le P. Lesserteur des Missions etrangeres a ecrit, il y a quelques annees, sous
le titre de : Les funerailles en Annam, une fort remarquable traduction d’une
parlie du Gia-le. La plupart des ceriimonies que nous d(3crivons dans notre
Riiuel funeraire ainsi que toutes les prieres qui y sont traduites, proviennent
du Tam-giao. Nous avons pris, dans le Gia-le, ce qui a rapport au culte des
ancetres, pour lequel, dans tout le pays annamite, nous n’avons jamais rencon-
lr(^ une seule divergence d’opinion ; nous avons empruntii aux lemons de Luro,
aujourd’hui introuvables, le passage relatif a Fadministration des biens du meme
culte, et nous donnons, dans un appendice, un extrait de la l(3gislation anna-
mite actuede concernant les funerailles, le deuil et le respect des tombeaux.

Nous n’avons jamais manque une occasion de controler de visu les dilfi^rentes
piiripeties des c(3r(?monies mortuaires dont nous parlous, nous indiquons les
dissemblances que nous avons rencontrees au cours de nos observations. Les
points obscurs des textes que nous avons eus a traduire nous ont ete expliques
par les bonzes, et nous nous sommes servi, pour nos recherches d’identification
des noms bouddbiques et des termes sanscrits^ des ouvrages suivants ;

Fou Kouo Ki, ou Relation des royaumes houddhiques, traduit du chinois et
uniioie par M. Abel PicmusaL l evn el complete par MM. Klaproth el Landresse;', 'ocr', 'review', false),
(18, '3', 'https://archive.org/download/lerituelfunerair00dumo/page/n18.jpg', 'AVANT-PROPOS

3

Methode de transcription des noms sanscrits figures en cimiois, par Stanislas
Julien;

Handbook of Chinese Buddhism, being a sanscrit-chinese dictionary, by
Ernest J. Eitel ;

Les fete<, annuellement celebrees d Einoui, par J.-J.-M. de Groot, traduit
par G.-G. Chavannes ;

Le lalita vistara, traduit par Foucaux;

A syllabic dictionary of the Chinese language, by Wells Williams;

The CHINESE readers manuel, by William Frederick Mayers.

Ayant ecrit cet ouvrage au point de vue trict des etudes d’etlmographie reli-
gieuse, nous y avons consigne tous les renseignements d’ordre scientilique que
nous avons reunis sur la matiere, et n’en avons ecarte aucun detail secondaire,
aucune formule sanscrite, quelque fastidieuse qu’en puisse paraitre la lecture.

11 nous eut ete facile, en operant un choix judicieux parmi ce faisceau de docu-
ments et en delaissant tout le reste, de faire un livre plus attrayant, mais nous
n’aurions pas donne, comme nous croyons I’avoirfait ici, une photographie aussi
exacte que possible de Tetat d’ame des Annamites en matiere de religion.

De tout ce mMange de croyances diverses et de pratiques absurdes, de cet
enchevetrement d’olympes dillerents se degage cependanl, on pourra s’en
convaincre, un ensemble d’aspirations d’une certaine portee philosophique et
d’une incontestable poesie.

Les Annamites ont Ibndu, sans les comprendre toujours, au creuset de leur naive
el primitive intelligence, les reminiscences des metaphysiques hindoues, et les
subtilites theologiques, le materialisme des taoistes, les conceptions symboliques
et philosophiques des chinois. Le pantheisme qu’ils en ont forme les reporte en
quelque sorte dans Techelle des temps par dela les Ghinois, par dela meme les
Indous, et les rapproche moralement des conceptions religieuses des premieres
races, de cedes, par exemple, des Aryas avant I’exode hors du Sapta-Sindhou.

Et la ne se bornent pas encore les rapprochements a operer car, si Ton isole
pour un instant la famille annamite de I’appareil chinois de pagodes et de man-
darins qui Tentoure, si on la considere seulement dans les grandes lignes tres
simpliliees de sa constitution, c’est-a-dire dans le caractere sacre de son chef, a
la Ibis maitre spirituel, directeur des rites, conservateur des traditions de la
famille et de la race, et dans Tesprit de subordination et de respect de ses mem-
bres envers la lignee ancestrale, les analogies deviennent plus appreciables et
elle ressort avec le relief de la famille antique chantee dans le Rig- Veda.

Nous ne pouvons mieux faire,, pour completer cet avant-propros, que de re-
produire le passage suivant d’un des etincelants articles que M. le vicomte
Eugene-Melchior de Vogue, de I’Academie Francaise, a consacre dans la Revue
des Deux-Mondes a la representation des colonies d’Asie a I’Exposition Univer-
selle de 1889 ; ce passage est relatif au livre que nous publions aujourd’hui, Cv
dont nous le prions de vouloir bien accepter I’hommage,', 'ocr', 'review', false),
(19, '4', 'https://archive.org/download/lerituelfunerair00dumo/page/n19.jpg', '4

AVANT-PROPOS

« Toutes ces ouvertures surl’Asie n’offrent qu’un interH secondaire, h cole des
ceremonies qu’on celebre depuis qnelques jours dans la pagode tonkinoise. Nons
devons cette revelation d I’ initiative de M. Dumoutier... il a Men vonlu m’ai-
der de ses lumieres et me communiquer les notes manuscrites de I’ouvrage qv’it
prepare sur le bouddhisme dans I’lndo-Chine ; il m’ a per mis d’y faire qnelqnes
emprunts. J’hesite a introdnirelelecteiir dans le sanctnaire des bonzes ; je crains
de ne pouvoir plus ni’en arracher, tant il passionne I’esprit, en Ini ouvrant des
horizons vastes et nouveaux.

« Une eglise catholiqne d’Jtalie ou d’Espagne, tres ornde de statues de saints,
et dont la decoration, la peinture, la sculpture auraient etc con/iees par hazard
d des ouvriers annamites ; telle est la pagode de Hanoi . Des tableaux de toite
jieinte sont accroclms aux boiseries ; ils o[j''renl des representations de t’enfer et du
jugement analogues aux fresqnes du ''inoyen-dge. Sur le devanl de I’autel, le riluel
ties prieres, des ojfrandes de fruits, des latnpes allumees, des baguettes d’encens
fumantes, le tison de bois d’aigle qui enlretient le feu perpetuel ; sur lesgradins
superieurs de cet autel, les statues dorees du bouddha, dans les attitudes consa-
rrees pour les diverses incarnations de la figure divine ; les images de Kouanin,
la vierge misericord ieuse el d’Ananda, le disciple prefere. — Descendue de la
Chine au Tonkin et dans I’Annam, la pure doctrine hindoue est arrivee dans la
peninsule tres materialisee, tres melee de superstitions palennes, de formules ma-
giques ; le taolsme s’esl taille une large place dans le pantheon bouddhique.
Aussi voit-on sur les cotes du temple les effigies dequelques empereurs divinises,
enlre mitres le Maitre du del, I’Empereur de Jade, qui habile dans la Grande-
Ourse ; ses deux subordonnes I’accompagnent, le Genie stellaire qui preside aux
naissances et celui qui preside d la mart.

« Uoffce commence, les bonzes montent ii V autel. On retrouve sur leurs trails le
caraclere indelebile que I’etal ecclesiastique imprime dans lout pays d la fgure
humaine. Ce sont, me dil mon guide, des gens convaincus, de bonne vie et
moeurs. L’off ciant el ses deux acolytes portent des coifj’ures d’etoffe en forme de
couronnes ; ils viennent de revetir des chapes de soie jaune, pareilles d relies tie
nos pretres. L’off ciant tienl dans ses mains Jointes un rosaire et une feur de 14-
tus ; en priant, il dirige la feur vers le dieu. Il se prosterne, recite des lilanieset
des oraisons, avec une gravite recueilUe ; les acolytes lui donnent les repons, en
frappant sur de petit gongs de bois et de niMal. Les bonzes nouent de cent facons
leurs doigts entrecroises ; ils fgurent ainsi les gestes sacramentels du Bouddha,
signes allegoriques des revolutions zodiacales, de la succession des jours et des
nuit.s. De temps d autre le clerge marche processionnellemenl autour de I’autel;
revenus dans le chautr, les pretres forment une chatne aux evolutions rapides ;
leurs pas fgurent alors sur la nedte une fgure geometrique, toujours la meme;
e’est le tai''ki, le signe de la formule ou les chinois ont enfermd tout le sens des
choses divines et des choses humaines. Le talki est un cercle dans lequel deux', 'ocr', 'review', false),
(20, '5', 'https://archive.org/download/lerituelfunerair00dumo/page/n20.jpg', 'AVANT-PROPOS

.)

jioinls opposes, generateurs de wmivements en sens contraires, donnenl naissance
() (lenx spirales susceptibles de se nieler d I’inlini. L’un deces points represenle le
principe du bicn, de la lumiere, de la chaleur, de la vie; I’autre le principe da
inal, de la nuit, da froid, de la niort. Le talki traduit aux yeux la conciliation
des contraires par le nioavement, feijailibre da nionde moral et du monde ma-
teriel, maintenn par le jeu des forces opposees. Le sym bole chinois contient en
puissance toates les explications de I’anivers aux(iuelles out abouti chez nous des
siecles d''obsercations experimentales et d’inductions savantes.

« Grace aux traductions de M. Darnoutier, nous pourrons bientot etudier les
principaux livres de prieres. On y discerne deux inspirations de vcdeur fort
inegales. L’ane prorient du tao''isme degenere ; elle a multiplie dans ces licres
des fonnules d’exorcisme contre tons les mauvais genies qui guettent I’homme ;
si I’on degage I’esprit general de ces formules de leur transcription particuliere
dans la pensee annaniite, on y retrouvera les exorcismes qui remplissent le dos-
sier criminel d’Urbain Grandier et des Ursulines de Loudun. Dans I’autre ins-
piration, on reconnait ce qui subsiste du boaddhisme primitif; elle a dicte des
prieres sou veraine meat belles . Feaillelons le Passeport pourle Ciel^ le Rituel fune-
raire des bonzes. II contient des oraisons et des preceptes cerOnoniaux pour tous
les genres de niort, pour le decapile, pour la victime de la foudre, d.u tigre, du
serpent. Introduit pres d’un moribond, le pretre prodig ae des conseils d I’dnie,
il lai indiqae les issues par od elle doit sortir du corps, les barques et les pouts
qu.’il faut eviter ensuite, ceux qu it convient d,e prendre parce qu’ils conduisent
ail mold Merou. Puis le bonze recite les prieres de I’agonie :

« fiC cici et la terre sonl dans le chaos, I’eau et le feu roiilent ensemble en
desoi''dri'', mais trois fleurs sc reunissent snr une seide tige, et le ligre est dornp-
le, l(‘ dragon asservi. Le miage de cinq couleurs s’etend siir le monde, il con-
lienl les cinq elements. Le Saint a[)parait. Le ciel se forme et se tient au-dessus,
la terre se degage et se tient an dessous ; an milieu sont tous les etres qui se
groupent ou se dispersent. Les enfants s’agenouillent aupres du mourant, le
bonze repele I’invoccUion : Le ciel et la terre sont assombris. Oh ! I’ame, sortez ! —
Et il dit des versets qui finissent ainsi. L’Esprit se condense’etretourne an neant
sans que son influence cesse de regir le monde. 11 persiste, invisible, inconnu,
incomprehensible, comme serait le reflet dans la mer d’une lune qui n’existerait
pas. Enfin, I’oraison dite du passage, ou du dernier soupir : Cette ame, venue
on ne sait d’oii, va gravir le chemin des trois Saints... La lumiere, la nature
hinnaine, la nature d’autrui, la nature du ciel, se reunissent en un seul souffle.
.\ cettc heure derniere je confesse mes fautes et demande le pardon ; j’ai pecho*
par ignorance; mon coeur etait mauvais, ma bouche etait impure : que le Boud-
dlia me pardonne. Apres la mart et la longue serie des exorcismes , pendant qu’on
accoinplit siir le defunt les prescriptions minutieuses du rituel, le bonze recite la
priere du fils : Le nommeN... reconnaissant des bienfaits de ses parents, qui
Font nourri pendant les trois premieres annees de son existence, qui lui ont', 'ocr', 'review', false),
(21, '6', 'https://archive.org/download/lerituelfunerair00dumo/page/n21.jpg', '6

AVANT-PROPOS

donne des vetements et une maison, vient faire le sacrifice, offrir les presents
et evoqiier lenr ame. Les traits de leur visage ont disparu, le son de leiir voix
s’est evanoui ; ainsi le vent d’automne fait tomber les feiiilles des arbres, et les
papillons vus en songe ne laissent aucune trace. Mais le souvenir est toiijours
vivanl dans le cceiir... Et les for mules pour revocation de Vdme continuent :
La vie el la mort sont des etats fort differenls, comme le am et le duong.

(Les deux principes fondamentaux) et tout aussi incomprehensibles Les

montagnes et les fleuves rendent la distance immense, les jours et les nuits soul

tristes dans le Tuyen-day L’ame le matin suit la pluie, et le soir elle erre

derriere les nuages, chasses par le vent sur les collines ou vers la mer. L’ame
s’eleve, les esprits (animaux) s’abaissent, fame plane dans le ciel, les esprils
rasent la surface du sol. L’ame est on ne saitou. L’ame n’entend-elle pas revoca-
tion ?

« Ces trop courtes citations donneront xme idee du symbol isjne grdcieux et
profond dont la religion annamite garde I’empreinte. La honzerie de I’Espla-
nade nous montre ce symbolisme vivant dans la decoration des sanctuaires et
dans la majeste des cdremonies ; elle nous montre V une des adaptations nationales
de la doctrine qiii regit cinq cent millions d’dmes, le tiers des liommes. J’ai mar-
que ce qui surprend tout d’abord le visiteur, la similitude frappante entre ces
sanctuaires, cette liturgie et I’appareil du culte ckretien dans les pays latins et
grecs ; similitude qui s’etend parfois aux conceptions essentielles. Quelcpies lecteurs
prendront pemt-etre en mauvaise part ce rapprochement, qui avait dejd fourni
un theme aux railleries faciles du xviiie siecle, cdors qii’on ignorait comment
vivait un bonze et ce qu’il croyait. Quand I’evidence d’un fait ou cl’une idee
cr''eve les yeux, il ne sert a rien de les detourner ; id comme partout, je crois
qu’il est maladroit de laisser I’esprit d’ironie et de destruction tirer avantage
de I’evidence ; je crois qu’il faut s’emparer resolument du fait ou del’idee et cher-
cher d les expliquer. Ce n’est pas le moment de rider d’un trait de plume ces
graves questions. Contentons-nous de rappeler ce que chacun suit, qu’il y a deux
explications de ce parallelisme des religions; I’explication orthodoxe, qui voit
partout un reflet des dogmes chretiens, les vestiges obscurcis d’une revdation ori-
ginelle ; I’explication de la science libre, mais respectueiise du divin, qui roil
dans I’univers le foyer d’un vaste travail d’epurcdion, oit I’idee religieiise, une
sous des vHements dissemblables , vatou jours s’elevant, s’illuminanl a mesure
qu’elle atteint des races superieures. liny a aucune incompatibilile radicale en-
tre les deux expliccdions ; une vue assez large pour embrasser et concilier ces
deux aspects de la verite, voila ce qu’il faut souhaiter a tons ceux qui ne sau-
raient trouver hors de cette vue la paix de iinleliigence. » (1)

Hanoi, ‘in novembre 189''2.

G. DUMOUTIEI!

(1) Eugene Melchior de Vogue. — Revue des Ueux-Mondes du 15 sepleuihrc 1889.', 'ocr', 'review', false),
(22, '7', 'https://archive.org/download/lerituelfunerair00dumo/page/n22.jpg', 'RITUKL FUNERAIRE DES ANNAMITES

Fonnide que doit lire le bonze qiiand it recoil avis de se rendre aiipres

d’un morihond :

« La doctrine est vaste. Qne ceux qiii ont des yeux observcnf. ct se garden!.
Les Genies sont puissants, ils protegent ceux qui professent la droiture de.s
pensees et la sincerite dii cceur. Adorez-les en vous-meme comme vous les
adorez snr les aulels, vous obtiendrez lout ce que vous leur demanderez. »

« Je n’ose lever les yeux, les trois Saints se manifestent et viennent secourir
les mortels ; void les bouddhas Ca-diep, (1), Tinh-quang, (%

lip niinh, (3) ; void les saints Chu-cong, (4), Khong lir, (5),
Lao-quan, (6), et les dix-mille bouddhas conduits par Thii h-ca, fIM (7).

(1) Ca-dicp, en Sanscrit Kas’yapa Bouddha. — C’etait un brahmane nalif de Benares, fils de
Brahniadatta et de bharmavarti. I.es boudhistes du Sud le considerent comme le 3r des 5 boud-
dlias du lialfia des Sages. Sakyamouni fut, sous son ancienne incarnation de I’rabhapala, le
disciple de Ca-diep et reput de lui la prophetie de son avenement a la sagesse supreme.

Les Annamites disent qu’il est le fils de Nhir-lai (Sakyamouni) et ils le placent toujours en
arriere et a droite de celui-ci (iNhivt dung thu-orng dam).

(2) Tuih-quang. — Cet''e expre>sion signilie lumiere pure, elle est en chinois la traduction
du Sanscrit vi.malanirbhasa, qui marque un degre de la sa.madhi, etat de contemplation ou
d’abstraction extatique.

Elle est sans doute tronquee et mise ici pour Tinh-quang-minh, qui est le nom chinois de
viMALAPRABHA, bouddha fabuleux

(3) llo-minh. — C’est Prabhap.ala, une ancienne incarnation de Sakyamouni quand il etait
disciple de'' Ivas’yapa Bouddha (Voy. note I.)

(4) Lhu-cong. — • Un des liommes les plus illustres de la Chine; philosophe, legislateur, il
])asse en outre pour avoir invente la boussole et I’avoir adaptee a une voitare qui pertnit,
aux and)assadeurs du Tonkin en Chine, de revenir sans autre guide dans leur pays. Pan 1 1 10
avani notre ere.

11 mourut charge d’ans et d’honneurs, cn 1105 avant J.-C.

''''5) Khong-tu-. — Confucius. 551-479 avant J.-C.

(6) Lao-quan. — Lao-tse, fohdateur de la secte, ou plutot du systeme philosophique
taoiste. 11 vivait a la fin du VF siecle avant notre ere.

Un certain nombre de ses disciples travestirent ses enseignements et fonderent une ecole
de mysticisme qui devint une veritable corruption du Bouddhisme. Ses adeptes eureut la
pretention de se rendre invisibles, d''acquerir I’immortalite, de predire I''avenir et de transmuter
les metaux. Ils peuplerent leur Olympe de Genies absurdes et de bonzes ascetes, et pai vinrent
a denature!’ completement le Bouddhisme en Chine, en Coree, au Japon et en Indo-Chine.

Lao-tse fut canonise Pan 666 de notre ere par Pempereur chinois Kao-tsoung.

(7) Thich-ca, Sakyamouni. — II est le dernier de la Sapta bouddha, c’est-ii-dire des
Sept bouddhas de Pantiquite qui sont; Vipas’yin, S''ikhin, Vis’vabhu, Krakutchanda, Kuuaka-
motiiii et Sakyamouni.

11 fait partie de la serie des sept Tathagatas et est le quatrieme seulement des mille
bouddhas du kalpa des Sages (Bhadrakalpa) qui est celui de notre epoque, et qui doit durer
236 millions d’annees sur lesquelles 151 millions sont deja ecoulees.', 'ocr', 'review', false),
(23, '8', 'https://archive.org/download/lerituelfunerair00dumo/page/n23.jpg', '8

REVUE LNDO-CHIXOISE

Voici les ames de tous les religieux de loutes les religions, et Ics esprits
giierriers gardiens des temples et des autels qui descendent en foule a mon
invocation. Offrons de I’encens et du betel. »

(11 allume deux baguettes odorantes et dispose des fragments de noix d’arec
et des chiques toutes faites sur un plateau, puis il continue) :

« G’est le nomme {un tel), de (tel village), de (tel huyen), qui me fait requc-
rir pour I’assister dans ses derniers moments ; je vous supplie de recevoir son
ame dans le gai sejour, ou de I’aider a supporter les epreuves qui lui sont ro-
se rvees. »

En pariant pour la maison du moribund , le bonze doit s''arreter sur le seuil de
sa porte et dire :

if. Le Maitre est puissant. Le Dragon bleu nous soutient a gauche, le Tigre
blanc nous protege a droite, le Moineau rouge nous garde par devant, et le
Guer) ier noir (''[), nous garde par derriere. Quand nous aurons fait trois cents
pas^ le tonnerre grondera scmblable au bruit du tambour, les bodhisattwas nous
precederont, la misericordieuse Quan-am, (^) nous suivra, et tous les

diables et tous les mauvais esprits se disperseront. (Oumpha t ;
cha thug, soa ha.) »

.^prcs avoir prononce cette derniere formule sanscrite, le
bonze trace sur la terre, avec son pied, un signe compose de
quatre lignes en long traversees par cinq lignes en travers
et il poursuit :

« Maintenant nous avons- trace le signe magique, quatre traits en long, cinq
trails en travers, avancons sans crainte. Vu-vmo’ng, (3), surveille le clie-
min, Xuy-viru, ''AH (4), eloigne les demons, notre Genie marche a nos cotes

(1) I.e Dragon tjleu, le ''t igre blanc, le Moineau rouge et le Guerrier noir sont les gardiens
des quatre plages du monde. lls commandent aux quatre points cardinaux. Le Guerrier noir
ou sombre Guerrier (Tran vii) commande le Mord.

(2) Quan-am. — Kouan-yin en chinois, c''est la deesse de la Grace divine et de la .Mise-
ricorde. Son nom est une traduction du Sanscrit Avai.okitesvaka, celui qui contemple et
existe pur lui-meme (de Groot). Cette divinite masculine, tramportee des Indes en Chine, se
grelfa sur une divinite feminine preexistante, nominee Miao-clien et des legendes se forme-
rent au point qu’il devint necessaire de creer, sous le meme nom, plusieurs personnages avec
des attitudes et des attributs differents. Il en est un dont la legende est purement annamite.

(3) Vu-virong. — litre posthume du fondateur de la dynastie chinoise des ''Pcheou. Ce
personnage, qui fnt un legistateur remarquable, un reformateur et un bienfaiteur de son peo-
ple, a des autels au ''tonkin. 11 vecnt de 1169 a 1116 avant ,I.-C.

(4) Xuy-viru. — Personnage legendaire, chef de rebelles, fauteur de desordres. Une tra-
dition en fait une sorte de Vulcain, chef de 81 forgerons qui avaient des coi’ps d’animaux et
qui forgeaient des armes de guerre.

11 aurait ete vaincu par le dieu de la pluie et le dieu des vents sous la direction de la lille
du Ciel. Les taoistes le considerent comme I’inventeur des armes de guerre el de Part de
I''astrologie ; son esprit babite la planete Mars, il preside au sort des combats. 11 aurait ete
contemporain de Iloang-de, 2697 avant J.-C.', 'ocr', 'review', false),
(24, '9', 'https://archive.org/download/lerituelfunerair00dumo/page/n24.jpg', 'RITUEL FUNERAIRB DES ANNAMITES

9

pour nous soutenir. Les voleurs etles brigands sont reJuitsa Tirnpuissance, les
diables ne peuvenl traverser ce chemin. Nam mo quaii Uie am ho tat. »

Puis le ’bonze buine I’air, fait une aspiration^ souffle a droite^ puis a gauche,
et sc tourne vers I’etoile Thien-ciro-ng,

Lorsqu’il arrive au seuil de la maison du moribontl, le bonze s’arretc, trace
on nouveau signe avec son pied, et dit :

« L’Est, I’Ouest, le Sud, le Nord. Que le Genie celeste Gia-la-dai-hac
H (1), nous protege du cote de Mau-giap (un des points de la bous-
sole chinoise). Puis il ajoute: 0am oti la chi Si soa ha ».

Quand le bonze entre dans la maison, il doit observer de ne pas s’asseoir du
cote de la boussole indique par le signe Thai-tue ouTir-khi^ ^

mais du cote du signe Sinh-khi ^ on Iloa-cai ^ ^ qui est ccliii du
souffle vivifiant (:2).

Quand il s’asseoit sur la natte il doit dire ;

c( Le ciel est en haut, la terre est en bas, parmi les dix-mille etres places
entre le ciel et la terre I’hommc est le plus parfait. »

Si les personnes de la famille olfrent qiielque chose au bonze, il doit refuser
si e’est un present, mais si e’est de la nourriture il doit accepter en disant:

(( Le dessus est lumineux, le dessous est lumineux, le milieu est lumineux, le
ciel et la terre tournent, lesanimaux naissent et meurent. Qu’il nous soit permis
de manger ces aliments et que les diables s’eloignent. La hj due soa ha. »

Si, a I’arrivee du bonze, le moribond n’est pas encore mort, on doit trans-
porter ce dernier au milieu de la maison, et lui tourner la tete du cote de Pest
alin qu’il puisse aspirer le souffle viviliant. 11 est defendu de pleurer dans la
maison, afm de ne pas effrayer le malade.

Pour transporter d’un endroita Pautreles agonisants, ilfaut seservirde femmes
pour les femmes et d’hommes pour les homines, afm d’observer la jirescription
bouddliique, qui dit qu’un homme ne doit pas mourir entre les mains d’lme
femme, et qu’une femme ne doit pas mourir entre les mains d’un homme.

Le bonze s’informe ensuite aupres du moribond si celui-ci a besoin de quelque
chose, et il lui dit.

« — Tres bien ainsi, tres bien ainsi, vous aurez ce que vous desirez. »

(I) Gia-la-dai-hac. — l*robablemeiit une maiivaise transcription pour Gia-ld-clai-dm, en
Sanscrit Kalodayin, nom d’un disciple de Sakyamouni qui se rcincarna dans Samanta-
])rabhasa.

i''i) Sinb-kbi se trouve, au premier mois de I’annee, du cote Ti ^ de la boussole; au deu-
xieme mois, c’e»t du cote Sum ; le troisieme mois, e’est au signe suivaiit, et ainsi de suite
de mois en mois avanejant chaque fois d’un signe sur la circonference de la boussole.

1‘our ebaque jour de la semaine il y a egalement un caractere cycliqne correspondant au
souffle vivifiant. Le jour Ti, , e’est le caractere 5 Suu, etc,', 'ocr', 'review', false),
(25, '10', 'https://archive.org/download/lerituelfunerair00dumo/page/n25.jpg', '10

RKVUK INDO-CIIINOISR

El il ajouLe Lrois Ibis :

« Nam mo a di da phat ».

Qiiand le malade enlre en agonie, on lui place ime baguetle entre les dents pour
lui tenir la bouche ouverte, c’esl afin de preparer le rite Phan-ham,
c’est-a-dire le repasdu mort. An moment du dernier souffle, on recouvre I’esto-
mac d’une piece de soie blanche qui doit avoir une longueur de sept tliw&c, c’est-
a-dii’e environ deux metres; elle est deslinee a recueillir le dernier soupir et a
s’impregner en quelque sorte du passage de I’ame, on appelle des loi''s cette
piece d’elofle I’ame en soie; on verra par la suite a quelles ceremonies parli-
culieres elle donnera lieu pendant et apres les funerailles.

Un pen avant le deimier soupir, il est presci’it de proceder au rite dit de pho
chiic fiM- Si le moribond venait a mourir tout a coup avant qu’on eiit eu le
temps d’accomplir ce I''ite, il faudi’ait laisser une nuit entiere s’ecouler et, le
lendemain, ne pas manquer de proceder aux cei’emonies presci’ites. On devi’a,
dans ce dernier cas, faire composer ti''ois amulettes speciales pour placer
a cole du mort.

11 faut obsei’ver avec attention de quel cote va sortir I’ame et frotler cette
partie du corps avec une baguette d’encens, afin d’empecher I’espril mauvais de
s’opposer au libre passage. L’endi''oit par oii I’ame va sortir du corps est signale
par la persistance de la chaleur.

Pendant I’agonie, le bonze, tenant a la main un papier sur lequel est
empreint le sceau dit du Pliat-nhan ^ A ou du bouddhisle, le place devant
les yeux du mourant, puis il le ramene vers le cote gauche de la poiti''ine. 11
prend une amulette et la place derriere I’epaule droite. Si le moiabond est une
femme, il precede de meme avec le sceau du houddhiste, mais place I’amulette
derriere I’epaule gauche.

Pendant cette ceremonie il doit dire cent fois :

(( Nam mo a di da phdt ».

II ajoute ensuite la formule sanscrite suivaule, qu’il repele sept fois pour un
homme, neuf fois pour une femme ;

« Oum y de yi de chi do an ye tri ba da la ni de » .

Autre formule usitee dans le meme cas ;

<( Oum ta kien ta kien chu phdt toi chung thank dai giac tien soa ha » .

Autre formule usitee dans le meme cas :

» Oum khai thien mon hong bat cha soa ha » .', 'ocr', 'review', false),
(26, '11', 'https://archive.org/download/lerituelfunerair00dumo/page/n26.jpg', 'RITUBL FUNBRAIRE DES ANNAWITES

11

Pri^re qu’on doit dire en faisant le geste sacr6 ou quyU (1) de Than-co*,

(2) :

« Le ciel etlaterre sont dans le chaos, I’eau el le feu- roulent ensemble en
desordre, mais Irois fleursse reunissent sur une seuletige, el leTigre estdompte,
le Dragon est asservi. Le nuage de cinq couleurs s’etend sur le monde, il repre-
sente les cinq elements et le Saint apparait. Le ciel se forme et se tient au-dessus,
la terre se degage et se tient au-dessous, an milieu sont tons les etres qui se

groupent ou se dispersent Cap cap sa ba ha. »

Pendant que le bonze dit ces prieres, les enfants du moribond doivenl
s’agenouiller et prononcer I’oraison suivante :

c( Nous obeissons a Phat et commandons a notre ame d’ecouter les prieres. »

Si I’agonie se prolonge c’est que Tame est inquiete el irresolue, le bonze doit
la rassurer et lui dire :

(( Voila que le ciel et la terre se sont assombris, oh! Fame, sortez! »

« Les divers esprits du corps se sont reunis pour n’en former qu’un seul,
observez la loi du Bouddha.

(( Nous indiquons a Fame quel chemin conduit au royaume du Bouddha,
c’est le chemin de Fest. L’ame salt aujourd’hui que la naissance et la mort sont
semblables. Qu’est la naissance?

(( L’ether produit le souffle, le souffle produit le feu, le feu produit Fean,
Feau produit la terre, mere de tous les etres ; la naissance est produite par le
rapprochement des choses.

« La mort est le retour a Forigine par le renversement des causes. La terre
dompte Feau, Feau dompte le feu, le feu dompte Fair, Fair domple Fether el
Fether reste Fether, la mort est produite par Fanlagonisme des choses.

« Le rapprochement fait naitre Fhomme, Fanlagonisme en degage le Saint.
L’homme et Phdt sont un meme etre. Le religieux devient Phat. L’ame doit se
penetrer de la formule de Bat-Nha; void la formule de Bat-Nha : Dans I’ether se
tient un etre et cet etre est I’ether lui-menie. Celui qui comprend ceci peut
transformer Fessence meme de sa propre nature, et parvenir a Felal de B6-de (B),
oii Fon ne connait plus ni la naissance, ni les malheurs, ni la mort...

(1) Les quyet sont des gestes mystiques, des sceaux de consecration, des figures sym-
boliques ; c’est une langue hieratique muette, liguree aver, les mains et les doigts, et dont
I’initiation est rigoureusement tenue secrete par les bonzes du Tonkin.

(2) Thdn-co est le Genie qui reside dans I’etoile Vega de la Lyre.

(3) B6-de, en Sanscrit Bodhi ou Sambodhi. C’est la qualite, la capar.ite, la connaissance
supreme, la sagesse eminente, I’intelligence absolue par laquelle on devient un Bouddha.
L’etre parvenu a cet etat d’affinement est soustrait aux lois des transmigrations terrestres et
ne connait plus ni la naissance, ni la maladie, ni la mort. On dit qu’il est entre dans le
Nirvana.', 'ocr', 'review', false),
(27, '12', 'https://archive.org/download/lerituelfunerair00dumo/page/n27.jpg', '12

REVUE INDO-CHINOISE

(( Gum (1), la terrc, I’cau, le feu, Fair, Fcllier. Cap-cap sa ban ha.

(( Oma, Fether se condense et produil le souflle, le char du Saint roule nuit et
jour, la lime s’eleve du cote de Giao-Thi.

(( Gam, le souffle se condense et produit Fesprit, Finfluence de Fesprit apaise
les elements, Fesprit fait descendre la paix et la conliance dajis le coeur des
homines.

« Gum, Fesprit se condense et retourne a Fether sans que son inlluence cesse
de regir le monde ; il persiste, mais il est invisihle et incomprehensihle, comme
serait le retlet dans la mer d’une lime qui n’existerait pas. »

J’RlErxE DU DERNIER SOUPIR, RITE PRIERE DU PASS.UiE

« Pour celui qui,toute sa vie, a rigoureusement observe les jirecejites, quelle
difficulte y a-t-il de parvenir au royaume du Bouddha? Le moindre effort le
Iransporte au sommel du Bao da, ® lit (2).

(( Gum, cette iime, venue on ne sail iFoii, va gravir le chemin des trois
Saints... Tat ban ha soa ha ».

« Gam, la lumiere, la nature humaine, la nature des choses, la nature du ciel
se reunissent en un seul souffle. Que la porte de jade s’ouvre et que ce souffle
sorte par les yeux. 11 y a en outre Fesprit du cu?iir, Fesprit du rein, Fesprit de
la tete, ils sont rejiaudus dans le corps lout cnlier; qu’ils sc reunissent aux
lemjies, jiassent dans la poitrine, de la dans Finlestin et sorlent par les parties
inferieiires du corps. Gum, Fame s’eleve jusqu’au royaume du Bouddha !

« La naissance et la mort sont deux termes, cc sont aussi deux commence-
ments. Dans la naissance des etres, la tete parait en premier lieu. Dans la mort,
c’est le pied qui meurt le premier.

« La mort prend les hommes par le pouce du jiied gauche, les femmes par
le pouce du pied droit; la mort monte par les jambes jusqu’aux organes gene-
rateiirs, puis elle atteint Fombilic, de Fombilic elle monte a la poitrine et de la
])oitrine a la gorge ; de la gorge la mort redescend dans les intestins et c’est
alors qu’elle arrete les battements du coeur.

« A ce moment, les esprits superieurs se reunissent, parcourent les reins,
se lixent un instant a la neuvitmie vertebre, remontent au sommet de la colonne
vertebrale, penetrent dans la tete et sortent pai’ les yeux.

(1) Oim, oil 6ni, est la syllabe invocatrice par e.xcellence dans la priere l)ouddlii(|iie, I’iii-
teijection d’adoration, la traduction de I’elan spantane de fame vers la divinite. (V. plus loin).

(!l) Le Bao da doit etre le mont Merou, mais nulle part nous ne favons vu transcrire de
cette fafon. 11 nous parait diflicile toutel''ois qu’il s’agisse d’un autre sommet. Le Merou est,
pour les liouddhistes, I’axe de I''univers, le suppoi t du ciel. II est entoure de sept cercles
concentriques de rocliers formant autant d’etages dans cliacun desquels se meut une des sept
categories d’etres vivants. Sa liauteur est de 168.000 yodjanas, un yodjana equivaut en
itineraire ii une journee de marche.', 'ocr', 'review', false),
(28, '13', 'https://archive.org/download/lerituelfunerair00dumo/page/n28.jpg', 'RITUEL PUNBRAIRE DBS ANNAMITES

13

(( Ouvrez-vons, portes chi ciel, et cpie les portes de la terre se ferment. Voici
le pont d’or cjiii conduit an chcinin de jade... Oum 6 a a hong bat sou ha.

« Est-il vrai, 6 Phat, cjue les portes de Test sont les yeux, la porte dii noi''d
les oreilles, la porte de Poiiesl le nez, la porte du siid la bouche, et les portes
(les deux principes am et diro’iig les ouverlures des parties inf(3rieures du corps?
Ce sont les portes du corps, c’est par elles que tout penetre ou sort, Paine et
les esprils doivent cjuitter le corps par ses voies naturelles pour rentrer dans
le sein de Phat.

« Lorsque Paine sera sortie du corps, elle renconirera le genie des Tam dgc
“ (1) qui Pinterpellera en lui disant :

« — Qui e.s-tu?

« — .le suis, (lira Paine, lils du Bouddha, j’ai acquis la Bo de.

« — Dis-moi done alors quels soul les parents du Bouddha?

« — Le piire du Bouddha s’appelle Hdn-hdn litca sa nnire s’appelle Jldch-
hdeh ^ jP/iq/ s’appelle Thanh finh sac hhong ''fpi (^), son fils

s’appelle La hdu cha ^ (3), son neveu s’appelle Y6 vi tia&ng ^ ^

(4), son arriere-neveu s’appelle A hang nga ^ (5), ne suis-je

pas veritablement un fils du Bouddha?

c( Trois Genies transportent Pameala porte de Liru-ly (6), Pobscuritii e.st
complete, Pame ne sail on elle est, on lui fait oiivrir les yeux, fermer les na-
rines et tourner le visage vers POccident ; elle franchit trois tleuves et trois mon-
lagnes et parvient au rivage ou Pattend la barque de Phat. Elle devra faire at-
tention de ne pas prendre la barque des diables; c’est la barque jaime qui esl
la barque du transport des ames, celle-la seule conduit au pays de Pest.

(( Pour franchir les torrents, elle rencontrera des pouts de difterentes couleurs,
qu’elle evite les ponts violets, ils condiiisent aiix enfers, les ]iont de Phat esl
rouge, il conduit au pays de Pest ».

(1) bitteralement, les trois poisons. I.es Tam doc sont les trois fleaux des taoi''stes, c’esl-
a-dire I’envie, la colt''re et le crime.

(2) Hdn-liun, Hdch-huch sont des siirnoms ou des abreviations dont nous ignorons I’origine.
Thanh-tinh-sdc-khong est un des qualilicatifs de Sakyamouni, il signifie Ptirete morale absoluc,
on le trouve dans une des traductions (par Kumaradjiva) du Paramartm.v samvarti satya

NIRDESA SUTR’A.

(3) C’est-a-dire Rahula ou Rahularhadra, premier fils (par Yas’odhara) et disciple de

Sakyamouni; descendant de Gautama Raliuganu, fondateur de la Vaibhachikali. II est revere
dans les bonzeries comme patron des Novices. It doit renaitre comme lils aine de tons les
Bouddhas, et specialement d’Ananda. •

(4) C’est un terme d’ abstraction qui signifie I’essence ou la qualite du non etre.

Vo vi est employe par les chinois pour exprimer le Nirvana.

(5) Nous n’avons pu identifier ce nom avec certitude ; il repondrait assez bien, comme
transcription chinoise, au Sanscrit anagamin qui exprime le 3^ degre de saintete, la 3° classe
des Aryas, ceux qui ne doivent plus renaitre sur la terre, bien qu’ils aient encore une exis-
tence a vivre comme devas.

(6) Le Licu-Uj est une pierre precieuse vitree de couleur bleue, on pourrait traduire par
la porte de lapis lazzuli.', 'ocr', 'review', false),
(29, '14', 'https://archive.org/download/lerituelfunerair00dumo/page/n29.jpg', '14

revue: indo-chinoise

Le bonze joinl le.s mains et (lit :

(( Na)ii )iw phdt da na. — La terre, le feu, I’air, le vide. — Oum, Tame va
soi''lir par la poiie de la bite, que le grand chef Bdng-dau (1), (pie le Gd-

nie Nir-oa (-)• ouvrent la porle de la tiHe a celte ame qui va sorlir.

(( Oum, ouvrez la porte du ciel, Soa ha. »

Qnand le souftle a cessf'', nn homme monte snr le toil de lamaison, au-dessus
de la parlie on se trouve la chambre mortuaire, toiirne son visage vers le nord
et, tenant un vied babit du mort, le collet dans la main droite et le pan dans
la main gauche, il I’ajipelle irois ibis a haute voix, apies quoi il descend par
I''autre cold et place le vCbement sur le cadavre, on bien le suspend a la chaise
d’honneur (cdi y th&j.

Apres la mort on enlfue la piece de soie blanche que Ton avail placde sur
la poitrine du moribond, et on la none d’une certaine maniere qni la fait vague-
ment ressembler a une figure humaine, avec des bras et des jambes. A partii
de ce moment elle est fame du mort, on la place sur un lit, on sur une table,
pendant tout le temps ([ue le cadavre reste a la maison; puis elle faccompagnera
a la s(q)ullure, depos(''''e sur un trone laqim, dans un char sp(3cial, et on la rap-
portera a la maison oii nous la retrouverons.

PORMUL.VIRE POUR L’ARSOLUTION DES PECHES

(( Gelui (pii recoit, au moment de son dernier soupir, I’absolution de ses pe-
ches, reprend fi^lat de piiretii primitive et monte au ciel. »

.\CTE DE CONTRITION PARF.AITE

« A cette heure derniiireje confesse toutes mes fautes et demande le pardon;
j’ai peclm par ignorance, mon coeur etait mauvais, ma bouche etait impure, que
le Boiiddha me pardonne. »

Cette priere, repetee trois fois, absoul tons les peches.

(!) P)dng-{laii est le chef des ties Fortiiiiees, dont commencent a parler les chroniques de
la dyiiaslie des Ts’in, au iiU siecle avant .l.-C. Ces lies (Rdiig-lai-so''u) devaieiit se tcouver
dans I’Est de la mer Jaune, en face des cotes de Chine; elles sont, disaient les Chinois,
hahitees par des genies aux corps etincelants qui se nourissent de pierres precieuses et
s’abreuvent a la fontaine de vie.

Diverses missions y furent envoyees pour en rapporter la pierce philosophale et le breuvage
d’immortalite. On suppose qu’il s’agissait du Japon.

(2) Personnage mythologique chinois, soeur de I’Empereur Phuc-Hi, auquel elle succeda.
(2738 avant .l.-C.). Certains auteurs lui donnent un corps de serpent et une tete de vache.
U’autres en font une sorte d’Eve, ou plutot de creatrice du genre liuniain (ju’elle aurait tire
ilu liinon de la terre fraichenient sortie du chaos.', 'ocr', 'review', false),
(30, '15', 'https://archive.org/download/lerituelfunerair00dumo/page/n30.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

15

PRIERE POUR l’ABSOLUTION DES PECHES DE MALVEILLANCE ET DE BRUTALITE
(( Nam mo tat bon phdt nha da tarn bat Id tdt da khe soa ha.

PRJERE POUR l’ABSOLUTION DU PECHE d’oRGUEIL :

« Oum, gia la de ya sa ban ha. »

PRIERE POUR OUVRIR A l’AME LES VOIES CELESTES :

« 0\m, da la ly tdt ban ha^ Nam mo a di da phdt. »

Dans le cas on le bonze, en arrivanl, trouverait la pcrsonne morte, il ferait
transporter le cadavre an milieu de la maison, la tete tournee du cote de Test,
en se placant lui-meme du cote de la boussole indique par le signe Hoa-cai
(^^)) puis, tenant d’une main trois baguettes d’encens et de I’autre un
baton, il crierait :

« Nam-mo

« Les soldatsa figure de tigre des districts de fOuest et les Dragons de la mer
du Nord gardent les ames dans I’enfer el protegent les vivants sur la terre. lls
disposent a leur gre du ventet de la pluie, du tonnerre et des eclairs. lls mon-
trent du doigt la montagne et la montagne s’ecroule ; ils montrent du doigt la
mer et la mer se dessectie. Par leur intercession, le fidele obtient d’arriver a
la plus extreme vieillesse, il pent se soustraire a I’inlluence des diables. »

« lls commandent aux Kim-ciro’ng ^ PjlJ (1), a Ket-gio’i-Chua IS #±(2),
a A-mftt-ly-de pP| ([M u Bai-minh-viro-ng ^ T (U\.

« Nam-mo

(( Long-viro’ng 3E (5) habite dans la mer du Tu-ri ^ (6). Le so-
leil, la lune, les etoiles liabitent, avec les lla-ba (7), I’immensite de I’es-

pace et Thuy-quan * t (8), le fond de la mer.

(1) Genies guerriers protecteurs du bouddhisme. Leur chef est le heros Vadjrapani, it est

arme de la massue de diamant (en Sanscrit Vadjra,en cliinois pronunciation annamite

Kim-cu-o-ng).

(2) l.’esprit qui none les trontieres.

(3) Litteralement le roi de I’Amrita, ou des aliments d’immortalile. Probablement Amrito-
DANA RADJA, prince de Magadha et oncle de Sakyamouni.

(4) Litteralement, le prince de la grande lamiere.

(5) Le roi des dragons. Les dragons sontles Nagas des Indou^, ce sont des etres superieurs
a rhomme et doues de raison. Les rois des dragons sont au nombre de cent soixante-dix-sept
et habitent les profondrurs de la mer.

(6) C’est I’ocean du sein duquel s’eleve le mont Merou (Tu-ri).

(7) Probablement une abreviation ou une corruption de la transcription chinoise du Sanscrit
ABHASVARAS, les devas de la lumiere (abba), biihitants de la 3° region celeste qui forme le
second Dhyana.

(S) Le seigii ur des eaux,', 'ocr', 'review', false),
(31, '16', 'https://archive.org/download/lerituelfunerair00dumo/page/n31.jpg', 'REVUE INDO-CHINOISE

Hi

« Le bouddha Bai-bi (1) sc tient debout pres de la porte de I’Est cl

rcgarde la iner. Long-vu-o’ng qui conduit les anies des morts une brancbc
de ileus a la main, va venir ici. Le bouddha Bai-bi et lous les bouddhas ])ro-
tegent les vivanls. Mille se dispersent et dix mille se transformenl.

« Nam mo, un million de bouddhas,

(( Nam mo, un million de lois,

« Nam mo, un million de religieux.

« Je me prosterne et je prie pour les ames cpii vont renaitre dans le pays des
« delices.

(( Nam mo phat da ya,

« Nam mo tany phat da ya,

a Nam mo tick ca man ni phat » (trois fois).

Le bonze ensuite Aiit disposer une petite table a la tete du lit mortuairc, cl
y allume quelques baguettes d’encens, puis il dit, a Irois reprises din''ei''enles,
la formule qui eloigne les diables :

« Oum ma ni bat min hong soa ha. »

ainsi que la formule dite de Vo-lhirung mm (2) qui se compose de trois
mots seulement :

« Onm a hong. »

Pour eloigner la foule des diables qui se precipite toujours dans les maisons
des morts, il est encore d’usage de sortir dans la rue, de crier le nom du defuni,
en priant Tame de revenir animer le cadavre, puis on jettc a la volee des poi-
gnees de sapkjues et de riz en interpellant les diables :

« Allez-vous-en, von.s etes rassasies. »

Ces diverses ceremonies etant accomplies, le bonze demande une marmite
neuve pleine d’eau, dans laquelle il fait dissoudre ou macerer cinq parfums dif-
ferents, a savoir : de la cannelle, de la badiane, de I’encens, du bois d’aigle, du
hois de sanlal, et il dit : « Que cette eau devienne odorante comme une fleur epa-
nouie, au-dessus se trouve le Genie de la constellation Ban q- (3) du nord,
au-dedans le Genie dela constellation Tam-lhai “ p (4). Que cette eau benite
lave les impuretes des ames et les prepare a jouir des felicites de I’autre monde.
C’est Lean du Bouddha Bai-bi, elle lavera les impuretes de mille generations et
de dix mille existences.

(1) Le clieu de la grande misericorde Adhimatra Karunika. Les Annamites en ont fail
une deesse qu’ils identifient avec une des formes de Quan-am.

(2) Vo-tlurd-ng : impermanence (de toute existence), en Sanscrit : Anitya. C’est le premier
des trois axiomes elementaires ou Trividya, qui sont : Limpermanence, la misere, la fragilite
de (’existence terrestre.

(3) l.e boisseau, partie quadrangulaire de la constellation de la Grande Ourse.

(4) Les trois terrasses. Six etoiles formant une partie de la Grande Ourse, par trois groupes
de deux etoiles, sous la portion de la constellation (ju’on appelle le Boisseau.', 'ocr', 'review', false),
(32, '17', 'https://archive.org/download/lerituelfunerair00dumo/page/n32.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

17

II plonge I’extremite de sa main droite dans I’eaii et fait, de ses doigts mouilles,
des impositions sur le cadavre en procedant dans I’ordre suivant : les yeux,
les oreilles, la bouche, les narines, I’anus et les organes sexuels, en repetant a
chaque imposition : « Nani mo a di da phdt.'' » Puis il ajoute :

« Prosternez-vous devant le saint Tran-nhir-thu''O’ng-tru (1)

qui se fit jadis religieux pour imiter Gia-na (2). Allumez une lampe et

qu’elle bride toute la nuit, afin que celui qui s’egare retrouve son chemin. »

Nam mo tue dang bo tat ma ha tat
Oum, than na than na
Vi nai la bat ra (deux fois)

Phoc ly phoc a phoc la
No ne hong phat cha, soa ha.

La famille se sert ensuite de cette eau pour laver le corps du defunt, les
fils doivent laver le corps de leur pere et les filles le corps de leur mere. On
laved’abord la partie superieure du corps, dela tete a I’estomac, puis, Fopera-
teur sort de la maison et se lave les mains ; il renlre ensuite et lave la seconde
partie du corps, de I’estomac a la ceinture, il sort de nouveau pour se laver les
mains et revienl terminer son operation. Apres s’etre lave les mains une troi-
sieme fois, il coupe les ongles du mort etenveloppe ce qui tombe dans un papier
que Fon placera dans le cercueil. L’eau qui a servi a laver le corps et les ser-
viettes qui Font essuye apres chaque operation, sont enterrees dans un endroit
convenable.

Apres la mort, quand le corps devient rigide, si les pieds se conservent
chauds, c’est Findice que Fame descend aux enfers. Si c’est le crane au con-
traire qui conserve la chaleur, c’est une preuve que Fame monte au ciel. Si le
crane, le ventre et les pieds conservent la chaleur un certain temps apres la
mort, c’esl un signe favorable qui signifie que Fame transmigrera dans une fa-
mille opulente et noble. Si la chaleur persiste au milieu du dos, Fame trans-
migrera dans le corps d’un mendiant.

Si Fanus se conserve chaud. Fame transmigrera dans un corps d’oiseau.
Quand les yeux restent ouverts apres la mort, c’est un signe favorable : Fame
du defunt transmigrera sous la forme humaine, mais cette seconde existence
sera d’abord traversee par des malheurs sans nombre. Si les yeux, d’abord
ouverts, viennent ensuite a se fermer, le mauvais presage disparaitra et Fon
pourra pronostiquer une seconde existence parfaitement calme. Quand la bouche
reste ouverte, c’est en general Findice d’une transmigration tres inferieure ;

(1) Probablement un religieux taoiste, nous n’avons pu I’identifier.

(2) Une mauvaise transcription pour SeSB KANADEVA, le deva Kana, disciple de
Ndgdrdjuna, qui vivait dans le Sud de I’lnde au ni® si^cle avant J.-C.

RUuel fundraire 2', 'ocr', 'review', false),
(33, '18', 'https://archive.org/download/lerituelfunerair00dumo/page/n33.jpg', '18

REVUE INDO-CHINOISE

mais le symplome le plus mauvais, c’est quand le mort garde une main lermee,
car c’est un signe certain que son esprit deviendra un diable Ra-Soua (1)
a la figure bleue et aux dents jaunes.

Quand le cadavre est lave selon le rife^ on le transporte sur un autre lit, on
lui appuie la tele sur un coussin et les neveux viennent I’habiller et lui mettre
le turban et les sandales ; on place ensuite sur le cole gauche du lit une table
sur laquelle on depose du riz, de I’eau-de-vie, des fruits et du the. Pendant ces
diverses operations, les fils et les neveux se tiennent debout et se lamentent
bruyamment apres quoi ils se prosternent deux fois. On place alors une
seconde table a droite du lit, et on y depose du riz et trois sapeques pour le
dernier repas.

Le dernier repas du mort est pratique de la fagon suivante : Le fils aine s’ap-
proche du cadavre, lequel tient loujours la baguette entre ses dents, et lui in-
troduit une sapeque et un peu de riz dans la partie gauche de la bouche (le
Gia-le, ritiiel de provenance chinoise, present de commencer par le cote droit).
On procede ainsi pour la partie droite, et ensuite pour la partie centrale. Les
families riches se servent de sapeques d’or ou d’argent. Quand tout est termine,
on enleve la baguette qui tenait les machoires ecartees. Le chef de la famille
alors vient s’asseoir a gauche de la table et un domestique apporte fame en soie
pour essuyer les yeux du cadavre, puis on recouvre la face d’un suaire et on
procede a la confection d’une banniere d’etolfe dont la richesse et la couleur
varient avec la situation de fortune de la famille, et on y peint ou on y brode,
a droite la date de la naissance du defunt, a gauche la date de sa mort, au
milieu ses noms, titres et qualites.

A partir de ce moment, il faut observer de tenir en permanence, sur une
petite table pres du cercueil, des aliments varies que Ton renouvelle a I’heure
des repas, en conviant chaque fois fame en soie d’en prendre sa part; deux
bougies de cire et des baguettes d’encens doivent bruler aupres, et de chaque
cote du plateau, on dispose deux bols de riz pour les diahles.

Le cercueil a ete apporte apres le lavage du corps ; il est rectangulaire et
forme de fortes planches. Les cercueils riches sonten bois precieux, soigneuse-
ment laques de rouge et parfois sculptes et dores; aux deux extremites sont
toujours peinls ou sculptes les deux caracteres chinois qui signifient bonheur et
longevite. L’interieur est soigneusement enduit d’un mastic de laque, de pou-
dre de charbon et de sable, et parfois de come de cerf pulverisee, auquel on
ajoute, dans certaines provinces, de la resine de pin ; ce mastic le rend com-
pletement etanche. On peint sur le fond, a finterieur, la figure de la Grande
Ourse ; dans les families riches, cette constellation est figuree par une serie
de trous dans une planche mobile; on place sous cette planche des palmes

(1) Corruption de A-tu-la IW#ii en Sanscrit asura, les plus puissants des demons,.', 'ocr', 'review', false),
(34, '19', 'https://archive.org/download/lerituelfunerair00dumo/page/n34.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

19

(le cycas revoluta, que les annamites appellent I’arbre de dix-mille ans (cty
van tue), des papiers votifs represenlant des sap^ues, et des racines de liveche
(xuyen khung).

On recouvre ensuile la planche mobile, et on garnit de meme la face interne
des parois et dii couvercle du cercueil de tres grandes amulettes imprimees', 'ocr', 'review', false),
(35, '20', 'https://archive.org/download/lerituelfunerair00dumo/page/n35.jpg', '20

REVUE INDO-CHINOISE

composees de signes et de phrases bizarres, enchevetres, et de phrases en Sans-
crit. On appelle ces amuleltes des biia.

L’ensevelissement se fait dansun long suaire de coton de couleur rouge ; le
corps est d’abord enveloppe de bandelettes, au milieu desquelles on place, a la

''

1

1

1

1

1

I

i oT''

Fig. 3. — Disposition des coins ou coussins autour du cadavre, dans le cercueil.

hauteur de la poitrine de la ceinture et des genoux, Irois bandes de papier sur
chacune desquelles est imprimee en gros caracteres rouges une phrase sans-
crite. Les amulettes, dont la forme et la redaction varient, ainsi que nous le
verrons plus loin, d’apres une foule de circonstances, soul disposees dans les
vetements et sur diverses parties du cadavre. On dispose tout autour du corps,
afm de lui donner une forme rectangulaire, des coins ou coussins de papier
rouge rembourres, specialement destines a cet usage, qu’on appelle bo-qiiyet,
apres quoi on none les coins du suaire ; les noeuds, au nombre de trois, sont
faits d’une fagon speciale, el les bouts de I’etoffe sont reunis et natles.

Pendant I’ensevelissement, si un membre de la famille se trouve hap tuoi
avec le mort, il doit quitter la maison sous peine de mourir sur le champ. On
est hp’p tuoi avec une personne quand les caracteres cycliques des deux dates
de naissance se suivent a un jour pres, quelque soit d’ailleurs l’%e de I’un ou
de I’autre.

PRIERE DE PHO CHUG DIA TANG
Cette priere serf au mort de passeporl
pour le ciel, elle doit elre ecrite sur du pa-
pier jaune avec de I’encre noire; on peut
aussi en obtenir des epreuves au moyen de
planches gravees, sur du papier ordinaire.
11 faut en faire deux copies; apres lecture,
on brule la premiere copie qui s’en va re-
joindre Tame, et I’autre est pliee et placee
dans la manche de Phabit du mort, ou elle
reste a la disposition des esprils gardiens du
cadavre. On doit la mettre dans la manche

(D

(1) Un des disciples de Sakyaniouni, tres en lionneur chez les Tonkinois qui le representent
sous les vetements d’uii bonze, avec le baton a anneaux, ou une branche de saule a la main.', 'ocr', 'review', false),
(36, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n36.jpg', 'BANDELETTES FUNERAIRES

PI. t

lilTUEL FUNEKAIKE DES ANNAMITES

I’liin- l:i pailit'' inlVniMii''P ilii roip.''-', 'ocr', 'review', false),
(37, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n37.jpg', '', 'ocr', 'review', false),
(38, '21', 'https://archive.org/download/lerituelfunerair00dumo/page/n38.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

21

gauche si c’est un homme, dans la manche droite si c’est une femme. L’entete
du passeporl est ornee de la figure ci-dessus :

TEXTE DE LA PRIERE

« Le royaume de Phai, a I’occident, est au-dessus du royaume de Xa-ba.

(( Les mjrites du Bouddha sont innombrables, personne ne peutles enume-
rer ; prions pour les ames afin qu’elles obtiennent de reposer en paix parrai les
lotus des trois precieux (Tani-bao ^ (''2).

(( L’annamite N... originaire du village de , du canton de , de la

sous-prefecture de , etc., a suivi la loi du Bouddha; il est fils de , est

no a , dans I’annee de , mois , jour , heure ; il est done

age de.... annees.

« Aujourd’hui il est decede a I’heure , dans le mois de...., de I’annce....,

etc., nous invitons son ame a penetrer dans le domaine des trois precieux pour
y jouir des fruits de la sagesse supreme qui .sont ; la delivrance definitive de
lous les maux, la pratique eternelle du bien, le pouvoir d’aider et d’assister
les hommes.

L’ame est placee sous la protection du Bouddha, de la Loi et du Glerge, c’est
pourquoi elle s’intitule fille du Bouddha. Elle considere Phat comme son
propre esprit, la doctrine comme son propre coeur, et le clerge comme son
propre corps. Elle veut etre la servante de Nhu--lai ^ ^ (3) obeir aux lois
de PhAt el recevoir le sceau de Thich-ca ^ (4-).

LES BUA FUNERAIRES

Le bua (cai bua), est une amulette tracee par le bonze taoique ou par le
sorcier sur une feuille de papier ou sur toute autre matiere, et a laquelle sont
attachees des vertus miraculenses.

lls sont composes de caracteres chinois, de forme cursive ou carree, la plu-
part du temps deformes et sans relation apparente les ims avec les autres.

(1; Saha ou Sahaloku, la capitate du chiliocosme. La portion inhabitee de tout univers, ou
se rendent tous les etres soumis a la transmigration.

(2) Les Irois precieux ou les Irois tremors; en Sanscrit Tiuratxa. On appelle ainsi la
trinite bouddhique, Bouddha, le sage supreme: Uharma, la doctrine, et Samgha, le clerge.
Bans les temples tonkinois, on ligure la trinite par trois statues semblabtes qui occupent
toujours le gradin superieur du sanctuaire. Ces statues representent Sakyamouni, Avalo-
KJTEs’vARA et Maitreya, qu’on appelle les boucldhas du passe, du present et de I’avenir.
On donne aussi le nom de trois tresors a une triade composee de Amitabha, Avalo-
KiTEs’vARA et Mahastama ; que les annamites appellent A-ri-da, Quan-am et Dai-chi.

(3, 4) Noms de Sakyamouni.', 'ocr', 'review', false),
(39, '22', 'https://archive.org/download/lerituelfunerair00dumo/page/n39.jpg', 'REVUE INDO-CHINOISE

Ils sont de plus bizarrement enchevetres avec des dessins representant le plus
souvent des yeux, des bouches, des teles humaines ou des corps humains tout
entiers; on y trouve aussi des phrases en Sanscrit (dhAranis), sortes de formules
empruntees aux livres bouddhiques chinois, mais dont ni les bonzes ni les
sorciers ne comprennent la signification.

On place en general les bua dans les parties de la maison qu’il s’agit de pro-
tegee centre les demons ; on les applique, ou bien on les dessine sur les vete-
ments d’une personne qu’on veut guerir. On administre encore les biia en guise
de medecine, soil qu’on en fasse des boulettes, soil qu’on les brule pour en
avaler la cendre, ou qu’on en frictionne la partie malade, ou qu’on en fasse des
infusions, des decoctions.

Lao-tse (Lao-tir ^ *^) passe, au Tonkin, pour avoir invente les bua et rien
n’est plus contraire a la verite. Lao-tze fut le createur d’un systeme philosophi-
que en opposition avec celui de Confucius, son contemporain, mais il n’a
jamais voulu fonder ni une religion ni meme un rituel social. Le taoi''sme, d’ou
procMent les amulettes et les formules de sortileges qui fourmillenl dans les
ceremonies religieuses annamites, n’est qu’une grossiere excroissance, une
deformation du bouddhisme chinois caracterisee par un ascetisme purement
fetichiste. C’est done sans aucune apparence de raison que les laoistes se pre-
tendent des disciples de Lao-tze.

11 est des formulaires tres compliques pour la redaction des amulettes, qui
doit etre toujours confiee a un bonze ou a un sorcier et jamais a un particulier.
Tous les jours ne sont pas egalement favorables pour se livrer a cette redac-
tion ; il existe a ce sujet des tables speciales de renseignements que Ton

doit rigoureusement consulter ; void un apergu des instructions qu’elles
contiennent :

Les ler, 5e et 9® mois, quand le bonze procedera a la confection des biia, il
devra s’asseoir le visage tourne du cote de I’Ouest.

Les 6e et 10® mois, il regardera le Sud.

Les 3®, 7e et 11® mois, il regardera I’Est.

Les 4®, 8® et 12e mois, il regardera le Nord.

La redaction sera toujours accompagnee d’un certain ceremonial et le redac-
leur s’y preparera quelques jours a I’avance par des prieresw

Quand un officiant, bonze ou sorcier, veut prendre le pinceau pour tracer un
biia, il lui est enjoint par le rituel de se recueillir et de chasser de son esprit
toute pensee etrangd’e; puis il allume des baguettes et prononce trois fois de
suite cette formule : « Ni an than ni tinh tan ni. »

Il s’approche ensuite des papiers qui doivent recevoir les biia, souffle legere-
ment dessus, saisit le pinceau, I’expose a la fumee des baguettes odorantes et
precede au trace des formules.', 'ocr', 'review', false),
(40, '23', 'https://archive.org/download/lerituelfunerair00dumo/page/n40.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

23

AMULETTES DES CINQ POINTS CARDINAUX

On les dispose a I’exterieur du cercueil.

La premiere represente la Tortue (Fig. 5) ; c est 1 embleme de Huyen-vu
le Giierrier noir, souverain de la partie nord du ciel. Le culte de Huyen-vu,
ou Tran-vu est un des plus anciens de la Chine; c’est un culte officiel

en honneur, surtout aujourd’hui, chezles populations meridionales de 1 Empire.
Les Chinois ont transmis ce culte aux
anciens peuples tributaires, les Anna-
mites Font adopte. Le brahmanisme
moderne a pour dieu du Nord Kuvera,
line des formes de Vais’ramana, que
les Mongols appellent Bisman tegri et
les chinois Pi-cha-meun. Nous n’avons
jamais rencontre dans les sanctuaires
du Tonkin le dieu du Nord sous ce
dernier nom chinois que les annamites
prononceraient Bi-sa-mon. II existe au
Japon (Bichamon) et les atlributs guer-
riers du dieu japonais rappellent ceux
du dieu annamite. (V. Eitel, Hand
book of Chinese buddhism.)

Au Tonkin, le Giierrier noir possede
plusieurs temples, dont le plus celebre
est celui dit du Grand-Bouddha de
Hanoi. Dans ce temple, erige au
XI® siecle de notre ere, par Ly Thanh-
tong on remarque la statue colossale
du genie en bronze noir ; elle date de
1680 et a ete fondue par les annamites dans un moule fait par des chinois.
Le serpent, qui se tord autour d une epee, figurant ainsi un caducee, accom-
pagne la tortue. Le serpent est generalement associe a la tortue comme attribut
de Huyen-vu, parce que les anciens chinois croyaient que la tortue n’avait pas
de male et qu''elle etait fecondee par le serpent.

La deuxieme amulette (Fig. 6), represente le Moineau rouge, Chu-tmo’c >
qui est le nom du souverain de la partie sud de FUnivers.

La troisieme (Fig. 7) est le Dragon bleu, Thanh-long qui regit I''Orient

du monde, et la quatrieme (Fig. 8), le Tigre blanc, Bach-ho qui exerce

son pouvoir sur FOccident.

Chacun de ces symboles etait autrefois figure sur un etendard, et ces etendards
accompagnaient toujours le roi ou les armees en campagne. L''etendard de Huyen-', 'ocr', 'review', false),
(41, '24', 'https://archive.org/download/lerituelfunerair00dumo/page/n41.jpg', '24

REVUE INDO>CflINOISE

vu, brode d’lme tortue et d’un serpent, etait fait d’une piece de soie noire
tailladee, sur un cote, de quatre longues dentelures.

Fig. 6. — Amulette du genie du Sud Fig. 8. — Amulette du genie de I''Ouest

(pour placer dans le cercueil) {pour placer dans le cercueil)

La cinquieme amulette (Fig. 9), qui se rapporte au Zenith, est un grimoirc
dans lequel on pent distinguer, parmi des traits enchevetres qui n’ont sans
doute aucune signification, la forme antique des caracteres chinois soleil et
lune et peut-etre aussi le caractere eternite (?)', 'ocr', 'review', false),
(42, '25', 'https://archive.org/download/lerituelfunerair00dumo/page/n42.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

25

Forniides magiques destinees a soustraire aux malheurs posthumes I’dme de
ceux qui meiirent sous I’influence des constellations suivantes, qui sont
nefastes.

CONSTELLATIONS SITUEES ENTRE LE SUD ET l’eST

La Come, Gidc — II faut prendre un tael
(poids) de clous de girofle et le suspendre la
porte de la maison, avec un bua peint sur une
ecoree de murier.

La Cour, Gang }tj- — Prendre un tael dephuc-
linh (1) et un os de buffle sur lequel on a peint un
bua, et enterrer le tout avec le mort.

La Fin des choses. Be . — Un tael de bois de
pin, sept feuilles de bach-dia-dwang (?)
sur lesquelles on peint un bua, et enterrer le tout
avec le mort.

Le Coeur, Tdm id''. — Suspendre au-dessus de
la porte quelques racines de Chrysantheme, et
enterrer avec le mort un bua peint sur une feuille
de plantain d’eau {md-de

CONSTELLATIONS SITUEES ENTRE l’EST ET LE NORD

La Vierge, iVS* — Delayer dans I’eau la
composition medicale nommee Can-hu''O’ng, la
placer au dehors de la porte et I’y laisser pendant
sept jours. Apres ce temps, prendre un peu de la
terre sur laquelle a repose le medicament, la
delayer dans I’eau, et se servir de cette eau pour
tracer le bua qu’on enterrera avec le mort.

Le Danger, Ngu — Suspendre a la porte
un tael de fer blanc et peindre sur une feuille de
plantain d’eau un bua qu’on enterrera avec le mort.

Le Pas, Khue — Suspendre au-dessus de la porte un tael d’argent,
ecrire sur un pied de cochon un bua que Ton enterrera avec le mort.

Les Pleiades, Mao — Peindre un bua sur une planchette d’amandier et
I’enterrer avec le mort.

Fig. 9. — Amulette du Zenith.
{pour placer dans le cercueil)

(1) Le Phuc-linh est une substance vegetale tres employee en medecine chinoise et anna-
mite, sur I’origine de laquelle il regne encore une tres grande incertitude. — G’est un tuber-
cule, que Ton a assimile a tort au genre smilax. On I’obtient en Cbine en enfouissant dans le
sol des morceaux d’un genre de pin non resineux, aux depens desquels il se developpe ;
aucune vegetation n’apparait a la surface du sol.', 'ocr', 'review', false),
(43, '26', 'https://archive.org/download/lerituelfunerair00dumo/page/n43.jpg', 'REVUE INDO-CHINOISE

L’Eperon, Chuy — Suspendre un miroir au-
dessus de la porte, ecrire un bua sur un paquel de
feiiilles d’achirante {Ngivu-tat ^ 0^) et I’enterrer
avec le mort.

CONSTELLATIONS SITUEES ENTRE l’OUEST ET LE SUD

Le Puits, Tlnh — Suspendre sur la porte un
peu de terre dite de la Vertu cdeste {Thien-dmc

Le Saule, Lieu ^[). — Peindre le bua sur une
plaque de Vien-chi iS- (emplatre medicinal), et
le suspendre au-dessus de la porte.

L’Etoile, Tinh ^ . — Ecrire le bua sur un miroir
et le suspendre au-dessus de la porte.

L’Aile, Diix — Ecrire le bua sur un couteau
et le suspendre au-dessus de la porte.

FORMULE DU BUA QU’ON DOIT PLACER DANS LES
VETEMENTS DU MORT (Fig. 10).

En tete de toutes les formules et am alettes taoiques
et maglques, on lit les deux mots Sac link, dont les
caracteres sont enchevelres, ou tout au moins ecrits
dune fa^on tres cursive, Ces mots signifient « Ordre
special » .

Le grimoire se termine le plus souvent, comme
celui que nous figurons ci-contre, par les mols Sat
qul, qui signifient Ttiez le diahle.

Les autres caracteres/ accompagnes de traits
bizarres, n’ont aucune relation entre eux et leur
reunion est tout a fait arbitraire.

Sur le cote droit de I’amulelte sont alignes dix
caracteres cycliques; sur le cote gauche sont repre-
sentes des mots sanscrits en caracteres chinois,
on lit :

An xi lam.
An bo lam.', 'ocr', 'review', false),
(44, '27', 'https://archive.org/download/lerituelfunerair00dumo/page/n44.jpg', 'RITUEL FUNERAIRE DBS ANNAMITES

27

An cha lam.

An ma ni bat mink hong (1).

En plagant ce bua parmi les vetements du mort, le bonze doit dire I’invoca-
tion suivanle, qui est aussi en Sanscrit :

An na mo ya.

Pha la dat ya.

Na ma mau nay.

Ra ma ni na.

Dau ma ni nha.

La bai mot dam.

Ra horn.

Soa ha.

Fig. 11. — Bua pour placer pres de la tete du mort.

II represente le ciel.

Quand on le place dans le cer-cueil on doit reciter I’oraison sanscrite ci-apres :

An horn dang hi.

An hi dang horn.

Les astres et les elements doivent etre representes chacun par une amulette
speciale dans la serie des grimoires dont on entoure le mort ; on y joint aussi
des amulettes particulieres dont on etend la serie a volonte suivant le degre
de credulite ou de fortune de la famille, tout cela est laisse a I’appreciation
des bonzes.

Les bua rituels, c’est-a-dire ceux dont il est difficile de se passer, quelque
pauvre que Ton soit, sont ceux du ciel, du soleil, de la lune, des etoiles, de
la lumiere, de I’eau, du bois, du metal et de Fair.

Fig. 12. — Bua figurant la terre.

On le place aux pieds du mort en disant :

An ma ni bat minh hong soa ha.

Fig. 13. — Biia figurant le soleil.

On le place a la gauche du mort en disant :

An luc yap luc at vien than top xiwt.

Soa ha.

(1) Ces formules, pour la plupart intraduisibles ne sont, outre des nonis de bouddlias, que
des syllabes sanscrites associees sans signification, mais a ia repetition desquelles sont attachees
des graces considerables, a la condition qu’elles soient correctement prononcees. Les annamites
les appellent Da-la-ni, c’est la transcription chinoise de leur nom Sanscrit Dharani.

Dans certaines ceremonies les bonzes les psalmodient interminablement, scandant chaque
syllabe d’un coup frappe avec une batte sur un gros morceau de bois evide en forme de grelot;
ils les brodent sur de petites bannieres {phic&n) que portent les femmes pieuses dans les pro-
cessions, et les associent, figures en caracteres chinbis ou en caracteres sanscrits, a la redaction
de toutes leurs formules d’ amulettes.', 'ocr', 'review', false),
(45, '28', 'https://archive.org/download/lerituelfunerair00dumo/page/n45.jpg', '28

REVUE INDO-CHINOISE

Fig- 12 Fig. 13 Fig. 14

Fig. 14. — Bua figurant la lune.

On le place a la droite du mort en disant :

An luc canh luc tan hong fan cha.

Soa ha.

Fig. 15. — Biia pour placer sur la face du mort.

B se compose des deux caracteres soleil et lune,
encadres dans un parafe. 11 symbolise’ la lumiere ;
on doit dire en le plagant :

An ha vi ro da ya vi xoa rue fa, ha.

Fig. 16. — Biia pour placer sur les deux yeux.

11 figure un personnage dont le corps est forme de
trois caracteres semblables qui signifient soleil, et de
trois fois le caractere del. 11 symbolise les etoiles,
son oraison est :

Aji luc giap luc at ngu sac fi quanh chicu reu.
Hap phuong hom fan tra xoa ha.', 'ocr', 'review', false),
(46, '29', 'https://archive.org/download/lerituelfunerair00dumo/page/n46.jpg', 'RITUEL FUISTERAIRE DES ANNAMITES

29

Fig. 15 Fig. 16 Fig. 17 Fig. 18 Fig. 19 Fig. 20

Fig. 17. — Bua pour placer sur les oreilles. II symbolise I''eau, son oraison
est ; All luc nhom luc qui bat khong thank tmi xoa ha.

Fig. 18. — Bua pour placer dans les narines. On y distingue, apres la
phrase sacramentelle de I’entete : six etoiles, le caractere trois soleils et

un (liable entre quatre montagnes, deux soleils entre deux cadavres et un diable.
11 symbolise le feu.

On doit dire en le plagant :

Kim than kim than bat xu bat van v6 Ian tho hung tien xoa ha.

Fig. 19. — Bua pour placer dans la bouche. On y voit quatre bouches, un
cadavre, un champ cultiv^ et deux arbaletes encadrees par sept 6toiles. II sym-
bolise le bois.

On doit dire en le plagant :

Nhat than nhat than phap ve trdng tan nhu lai bao tuong cap xoa ha.

Fig. 20. — Bua pour placer sur la poitrine; il symbolise le metal. L’oraison
suivante qui lui est speciale est, contrairement aux precedentes, ecrite partie
en chinois : Que dans I’etendue immense, la joie delate dternellement.

He ya ro xoa ha.', 'ocr', 'review', false),
(47, '30', 'https://archive.org/download/lerituelfunerair00dumo/page/n47.jpg', '30

REVUE INDO-CHINOISE

Ktfj. 21 Fig. 22 Fig. 23 Fig. 24

Fig. 21 . — Bua pour placer sur le nombril. — II symbolise Fair.

On doit en le plagant, dire I’invocalion suivante :

(( An ha ro da ra vi xa rue nang mo tdt xoa ha. »

Fig. 22. — Bua pour placer dans les deux mains : — II represente une figure
humaine sur un corps forme de deux caracteres opposes signifiant Fun et
Fautre cadavre. Des caracteres chinois .sont alignes dans Fintervalle, on y voit
trois soleils une naissance entre deux cieux, un ceil sans prunelle entre six
bouches.

On lit au-dessous le mot oubli et au bas celui de naissance celeste. L’oraison
est en chinois :

« Je supplie le grand Saint des dix mondes d’aider et de proUger mon corps
« dans ses transformations, contre le Tigre de droite et centre le Dragon de
(( gauche. »

Fig. 23. — Bua pour placer sur le pied gauche.

Fig. 24. — Bua pour placer sur le pied droit.

Le premier peut se lire ainsi : Trancher le cadavre de la montagne; le carac-
lere trancher est entoure d’un parafo.', 'ocr', 'review', false),
(48, '31', 'https://archive.org/download/lerituelfunerair00dumo/page/n48.jpg', 'RITTTEL PUNERAIRE DES ANNAMITES

31

Le deuxieme comprend seulement le caractere « puits », entoure d’un parafe.
L’in vocation esl la meme pour les deux, elle est redigee en chinois :

« Le ciel esl rond, la terre esl carree, comme le temple aux neuf poutres et
((. aux dix colonnes, »

FORMULE SYMBOLIQUE DESTINEE A RECOUVRIR LE SOMMET DE LA TETE DU MORT

Elle se compose des huit trigrammes de Phuc-hi, ou bat quai, lesquels
correspondent aux huit directions de I’espace ; nord, sud, est, ouest, nord-
ouest, nord-est, sud-est, sud-ouest; aux huit periodes de I’annee; le com-
mencement du printemps, I’equinoxe du printemps, le commencement de

Fig. 85', 'ocr', 'review', false),
(49, '32', 'https://archive.org/download/lerituelfunerair00dumo/page/n49.jpg', '3^

REVUE INDO-CHINOISE

I’automne, I’equinoxe d’automne, le commencement de I’hiver, le solstice
d’hiver; le commencement de I’ete, le solstice d’ete, et aux huit matieres
sonores qui sont : la calebasse, la terre cuite, le cuir, le bois, la pierre, le
metal, la sole, le bambou. Le nom des trigrammes est ecrit en chinois dans
I’interieur du cercle : kien, le ciel; duai, les sources des montagnes; li, le feu;
chan, le tonnerre; ton la terre; kham, les montagnes; can, les sources des
plaines; khon, les vents. — Entre les trigrammes, dans le cercle exterieur,
on lit huit caracteres chinois qui ne sont que la transcription de la phrase
hieratique sanscrite.

Oum ma ni bat min hong xoa ha

Aux angles du carre, forme de huit signes magiques appeles toe, se trouvent
quatre caracteres chinois dont la reunion donne cette phrase : Vang sink tinh
do (Qu’il renaisse dans le lieu purilie).

FORMULE SANSCRITE d’INVOCATION A CHUAN DE (1)

Elle se place sur le front du mort.

Fig. 26

(1) En Sanscrit : Tchundi. C’est une divinite d’origine brahinanique, une forme vindicative
de Maritchi, personnification de la lumiere, emanation de Rrahma. Chez les bouddliistes
chinois, elle est la deesse de la lumiere et se tient au-dessus du soleil et de la lune. Chez les
taoistes, on I’appellent Reine du Ciel. Les bonzes annamites la confondent souvent avec une
des formes de Quan-am, deesse de la grace divine et la misericordr. (Voy. p. 8, note 2 et
p, 16 note 1).', 'ocr', 'review', false),
(50, '33', 'https://archive.org/download/lerituelfunerair00dumo/page/n50.jpg', 'RITUEL FUNBRAIRE DBS ANNAMITES

33

Pour lire cette priere on prononce d’abord le mot du centre, oum; le mot
qui se trouve immediatement au-dessous, sur la circonference, est celui qui

; 1 ^ lermine la phrase; on lira done a
partir du suivant en procedant de

gauche i droite : chiel le chau le
elmdn (le sa ha ha.

PRIERE DE L ABLUTION OCCIPITALE

Formule sanscrite d’invocation
{(ihclram) a Amogha, celebre S’ra-
mana du nord de I’Inde, qui suivit
en Chine son professeur Vadjrabodhi
vers 7 1 9 de noire ere. Ce fut lui qui
introduisit dans les livres chinois une
nouvelle maniere de transcription
du Sanscrit (1) (Fig. 27).

Cette priere se lit verticalement
en commen^ant par le haul :

Own a mo gia ni In ta nang ma
cha rnau nai la phu ne bat nal ma
nhdp cha kha bat la mat da ya hong.

De chaque cote se trouvent deux
lignes en blanc sur lesquelles on
inscrit le nom du mort et la date de
son deces.

Quand chacun des membres et
les parties essenlielles du corps sont
ainsi garanlis contre Finfluence
nefaste des diables, on recouvre le
corps tout entier d’unvaste biia que
I’on peut rediger d’apres quatre
formules differentes. Ce bua se
nom me la grande fleur de lotus
(dai lien hoa). Nous
donnons ci-apres les modeles re-
duits de ces quatre bua.

Fie. 27

(1) Eitel. — Hand-book of Chinese buddliism, op. cit.

Riluel funeraire', 'ocr', 'review', false),
(51, '34', 'https://archive.org/download/lerituelfunerair00dumo/page/n51.jpg', 'Tiimnim

34

RBWUE INDO-CHINOISK

Fig. 28. — Premier modele.', 'ocr', 'review', false),
(52, '35', 'https://archive.org/download/lerituelfunerair00dumo/page/n52.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

35

Fig. 29. — Deuxifeme modele.

S^ll', 'ocr', 'review', false),
(53, '36', 'https://archive.org/download/lerituelfunerair00dumo/page/n53.jpg', '36

REVUE INDO-CH INCISE

Fig. 30. — Troisieme modele.', 'ocr', 'review', false),
(54, '37', 'https://archive.org/download/lerituelfunerair00dumo/page/n54.jpg', 'RITUEL PUNERAIRB DES ANNAMITES', 'ocr', 'review', false),
(55, '38', 'https://archive.org/download/lerituelfunerair00dumo/page/n55.jpg', '38

REVUE INDO-UHINOISE

AMULETTES QU’ON DOIT COLLED AUX I''AROIS DU CERCUEIL

/

Fif;. 32. — A I’interieni''
du rouvercle, du cote de
la tete.

BUA QU’ON DOIT COLDER AU MILIEU INTERINE DU COUVERCLE DU CERCUEIL,
ET QU’ON RECOUVRE ENSUITE ENTIEREMENT DE DAI''IER JAUiXE (Fig. 36)

La figure centrale du bua represente la lerre au milieu des quatre saisons,
elle est enlouree de trois cercles concentriques de caracleres. Le premier
represente les lettres du cycle, le 2e donne une nomenclature de 24 etoiles
ou constellations, le 3e est une suite de dharanis.

An yet dc yet de.

Ba la yet de.

Da la tang yet de.

Bo de, that doa ta baha, soa ha.

Quatre autres dharanis sont disposees en carre :

An dat that ba ladhi ya rue, xoa ha.
An ma ni bat ninh hong, xoa ha.

An ba ni, xao ha.

An ha mat yi do ba thi, xoa ha.', 'ocr', 'review', false),
(56, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n56.jpg', '', 'ocr', 'review', false),
(57, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n57.jpg', '', 'ocr', 'review', false),
(58, '39', 'https://archive.org/download/lerituelfunerair00dumo/page/n58.jpg', 'RITUEL FUNERAIRE DES ANNAMITFS

39

II est interdit de placer dans le cercueil, a cote du cadavre, des matieres
(Tor et d’argent et des pierres precieuses.

Fig. 36

IndependaniLnent des pialiques ci-dessus enumerees, il est encore d’usage
de prendre trois feiiilles de papier d’environ f, rente centimetres carres, d’ecrire
sur chacnnc d’elles un caractere, et d’en recouvrir I’abdomen, la poitrine et
la face du cadavre. Voici quels sont les signes indiques par le formulaire.

oil

m

se prononce an ou oum

ou

4

se prononce a

oil

se prononce hong

Quand on emploie ces trois papiers, que les bonzes appellent Tam-gioi
(hjS) , on les fixe an nioyen de bandelettes de coton sur lesquelles on colle
les bandes de papier a phrases sanscrites dont nous avons parle precedemrnenl
et dont nous donnons ci-apres le modele reduit PI. 2.', 'ocr', 'review', false),
(59, '40', 'https://archive.org/download/lerituelfunerair00dumo/page/n59.jpg', '40

REVUE INDO-CHINOISE

, SCEAUX HI^RATIQUES DES TROIS DOCTRINES

Tam-giao

Le premier est le sceau de Sakyamoiini,
le second celiii de Confucius^ le tndsieme
celui de Lao-tse (Fig. 37).

Ces sceaux, imprimcs cn rouge siir des
papiers blanrs, on en noir sur des papiers
rouges, constituent iin talisman souverain
contre les possessions demoniaques.

Leur redaction, cornme celle des biia,
n’est qu’iin grimoire dont les elements, merne
quand ils sont rcconnaissables, n’offrent a
I’espiit aucun sens, aiiciine signification.

On les place aussi sur les cercueils; le
premier sur la pailie correspondant a la
tete. le second au milieu et le troisieme
an pied.

INTERPRETATION UES GRANDES PLANCHES

La PL 3 est le grimoire taoique que I’on
doit coller sur la face interne du couvercle du
cercueil, il presente un melange incoherent
de phrases sanscriies, d’invocationschinoises,
de noms bouddhiqucs et de noms taoiques,
le tout enchevetre de figures cabalistiques
et de parafes rnagiques.

On lit d’abord une phrase partie sanscrite
(transcription chinoise) et partie chinoise.

Nam. mo li sat ya am ha tarn gi&i sat
ya ba ha yet de sat bd ha.

. Onm de the ddt do vi nanh do de bd da
ya horn bat cha xoa ha.

Oum Sat qui (tuer le diable).

0am Cham qui (trancher le diable).

Puis vient la figure de la Grande Ourse;
c’esi une constellation qui tienlheancoupde place dans les riluelstaoiques,chacune
des etoiles porle un nom chinois . Thw&c, Khoi, Day, Anh, Tat, Phu, Phiu.
Une inscription sino-sanscrite suit le trace de la conslellation.

Oum, nien giai tria nguyea giai trw.

Oum, nhdt giai tho-i giai tna.

Au-dessous, on lit en chinois : que tous les mauvais esprits disparaissent
au plus vite. (Nhdt thiet hung than gid toe khaa).

-t±.

710°

1 j -j

min

is

Fig. 37', 'ocr', 'review', false),
(60, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n60.jpg', '', 'ocr', 'review', false),
(61, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n61.jpg', '', 'ocr', 'review', false),
(62, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n62.jpg', '', 'ocr', 'review', false),
(63, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n63.jpg', '', 'ocr', 'review', false),
(64, '41', 'https://archive.org/download/lerituelfunerair00dumo/page/n64.jpg', 'RITUEL PUNBRAIRE DES ANNAMITES

41

Les noms des 24 principales constellations des astronomes chinois entourent
les figures de quatre personnages qui represenlenl les gardiens du monde ; ils
president aux qualre points cardinaux.

Gelui du Nord s’appelle : Bdcphwomg da van thim vwo-ng

Gelui du Sud ; Nam phu-o-ng tang trw&ng Ihien vwo-ng

Gelui de I’Ouest : Tag phwo-ng qudng mm thim vwo-ng

Gelui de I’Est ; Bong phico-ng tri qudc thim vwo-ng

On lit autour de ces personnages diverses f''ormules comme, Feu da del Ces

quatre souverains chassent les demons Ces six for mules dispersent les

mauvais esprits.

Au centre, une dharani.

Oum ma ni bat min hong, et au-dessous une place blanche dans laquelle on
doitecrire lenom du morl ; le cartouche se tcrmine par le mot sat qui, tuez le
diable.

Enfin, dans cinq cartouches disposes en quinconce on lit, en commengant
par le cartouche du milieu, une phrase a-sez amphigourique, laquelle d’apres
les bonzes donnerait les dilferents sens du irigramme can, du tableau magique
de Phqc-hi, a savoir : dendue, prosperite, gloire et purete.

La PL 4 est destinee a recouvrir une des parois laterales internes, elle
debute, immediatement apres I’objurgalion Sach linh par I’enonciation de la
Triratna ou des trois Tresors : Bouddha, Dharma, Sanga (1).

Phdp boo ^ ^ la loi, Phqt bdo ^ le Bouddha, ou la Bodhi (bo de
sagesse supreme), et Tang bdo ^ le clerge. Puis viennenl de chaque cote
deux formules de sorcellerie, et cinq ligures humaines dont le corps est forme
d’un bua ; trois d’entre dies se terminent par trois dharanis.

(I) La TRIRATNA OU RATNATRAYA (en cliiiiois San pao; pr. annamite tarn bao) signi-

tie la doctrine de la trinite, particuliere au boiiddliisine du Nord ; elle a pris naissance de
I’antique formule bouddhique tris’arana (les trois refuges). Sous I’influence combinee du
Brahmanisme, lequel prit une trimourti (Brahma, Vishnu, Siva), et de la philosopbie de
I’ecole Malidijdna ou de la grande Translation ([ui prit la doctrine du Trikdya ou des trois
corps (trois representations de Bouddha : sa statue, ses enseignements, et son sthoupa),

les bouddhistes du Thibet et de la Chine, et par ces derniers ceux du Tonkin, rattachaient
a une seule personnalite vivante les attributs des trois refuges ou aspirations de la, foi
(Tris’arana), c’est-a-dire Bouddha, Dharma et Sangha (la sagesse supreme, la loi, le clerge).

11s considerent la sagesse supreme (Bodlii) comme la caracteristique essentielle du Bouddha
historique, des enseignements (ju’il professa et du corps religieux qui est aujourd’hui le repre-
sentant de Tun et de I’autre, charge de la conservation et de la transmission du dogme.

Cette figure, ou plutot cette doctrine des trois Tresors est consideree, par les bouddhistes du
Nepaul et par les adeptes de I’ecole Tantra, comme resumant des formules Ires ahstraites de
metaphysique bouddhique ; les bonzes taoistes ne comprennent plus rien a la Triratna, ils n’y
voient plus qu’une reunion de trois statues, representant, soit Amitabha avec Avaiokites’vara
et Mahastama, ou bien Sakyamouni avec Avalokytes’vara et Maitreya ; et ils appellent celtc
triade le bouddha present, le Bouddha passe et le Bouddha futur. (V. Eitel.) op. cit.', 'ocr', 'review', false),
(65, '42', 'https://archive.org/download/lerituelfunerair00dumo/page/n65.jpg', '42

REVUE INDO-CHINOISE

Oum ma ni bat min hong.

Onm xilam oum bo lam
Onm ma ni bat min hong.

Un lotus a liuit petales contient au centre une phrase chinoise qui signilie :
que le lotus wax mille petales s’eleve sur le tonibeau.

Au centre, on voit une figure humaine toute herissee de caracteres, elle reprc-
sente un mauvais genie ; au milieu de parafes magiqucs (toe), et de caracteres
cycliques, on lit; chassez les mauvaises annees, les mauvais mois, les mauvais
jours, les mauvaises saisons.

Chassez les mauvais esprits des fils, des petits-fils, gendres el brus, de tons
reux qui meuvent ajires Page de 12 ans (1).

Sur la.partie centrale du corps de cette figure, un espace blanc est laisse, dans
lequel on doit ccrire le nom du mauvais genie dont on craint I’inlluence sur
fame a sa sortie du corps du defunt. Au-dessus de cette place blanche, qui cor-
respond a la |toilrinedu personnage figure, se trouvent trois lignes verticales
de chacune deux caracteres ; elles enoncenl le nom des trois esprits gardiens du
corps : Banh kieu ^ qui garde la gauche, Banh cm ^ ^ qui garde le
centre, Banh chat ^ ^ qui garde la droite.

Sur le bras grauebe de la figure, on lit des caracteres chinois qui signifient:
le feu, le vent, feau, le puits, le vide ; autour du corps sont enroulees des
objurgalions a pen pres ininlelligibles pour extermiiier les demons, chasser les
mauvaises inllueiices, conjurer les mauvaises annees et les jours nelastes.

Aii-dessous, au milieu d’un tableau carre que I’on appelle le tableau des fron-
tieres du monde deXa ba ^ (2), s’epanouit un lotus a 18 petales; au centre

de la lleur se voil la liguralion chinoise du mot Sanscrit oum, (ou phi tot aum)
Ge mol, nous favons deja dit, csl une interjection mystique; elle est d’une cffi-
cacile absolue dans les objurgations, les exorcismes et loiites les ceremonies magi-
(]ues; (‘lie pnici''de pres([ue loutes les jiriil’res, elle derive de I’llindoiiisme par le
Boiiddhisme lhib(3lain, etaurait (Me iniroduite on Chine par fecole Yogatcharya.
0 reiuvsentait Vishnou, u reprt''scnlail Siva, et m Brahma.

Sur chacune des p(ilales de la prcnii(M''c rangue, on lil alternativement : mille
bouddhas, mille lois, mille cierges. Deux cartouches ligurent f(3clat du soleil et

(1) Les es|)rits vitau\ des eiifaiits rnorts au-dessoi(s de 12 ans ne penveiit exei’cer auciine
action nianvaise ; seuls, les esprits vitaux de ceux ()ui ineurent au-dessus de cet age peuvent
nuire aux lioniiiies. ((pii, on, etc.)

(2) l.e monde de Xa lia, en Sanscrit Salta expli([ue par ces mots

Iitt(irale(nent le monde des sonlfeances, on par ttt # 2 Ki. litteralement, la capi-
tule du, chdiocosme. G’est la portion liaLitee de tout univers, celle (pii comprend tons les etres
soumis a la transmigration et ayant Lesoin des instructions du ttouddha ; elle est divis(ie en
trois rnondes gouvermis par Sidiampati. (Eitel, op. cit.)', 'ocr', 'review', false),
(66, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n66.jpg', 'PI. 5

KITUCL FVNLHAinC

IN.VAHirU', 'ocr', 'review', false),
(67, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n67.jpg', '', 'ocr', 'review', false),
(68, '43', 'https://archive.org/download/lerituelfunerair00dumo/page/n68.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

43

I’eclat dela lune; entre les deux se trouve le tableau magique de Van-viro-ng dont
chacun des trigrammes est compile par le mot chinois qui, (liable; au centre est
encore ecrit le mot Sanscrit oum. Autour et en caracteres sanscrits, on lit la
fameuse formule d’Avalokites’wara : Oum nia ni bat min bong. Entin le grimoire
est lermine par un nom propre, c’est celui d’un demon celebre, Nguyen-
linh-(piang; il est entoure de parafes magiques et de cartouches contenant le
mot (liable et la phrase exterminez les diables.

La PI. 5 doit recouvrir la seconde paroi interne du cercueil ; elle est enliere-
ment ecrite en langue et caracteres sanscrits, a I’exception d’une nomenclature
de dix caracteres cycliques chinois dont chacun est precede du cliiHre multi-
plicateur six, ce qui produit au total le cycle de soixante ans.

« Luc giap, Inc at, luc hinh, luc dinh, luc mau, luc ki, luc canli, luc tan,
luc nham, luc qui. »

Void quelle est la transci''iption des formules sanscrites.

Oum xi-lam.

Oum bo-lam.

Oum lam.

Ouui hong.

''l>''c Phrase; Oum a mo ga phoc lo (hd gla na lua mdu naila ant

Oum ma ni bat min hong, xoa-ha.

Phrase; Oum nia ni bat min hong ni ma ni nha la bai mot thudn ga
hong, xoa-ha.

Ces memes dharanis sont en outre repetees sur deux lignes lalerales, mais
elles sont transcrites en caractd’es chinois.

Le tout est terminc par le mot chinois protection, (4 par un swastika.

La PI. 6 doit tapisser le fond du cercueil; elle est eiilierement composee
de dharanis en caracteres ti’cs anciens on deforrnes comnie, du reste, la plus
grande partie du sansci''it (|u’on trouve dans les rituels annaniiles.

Certaines bonzeries delivrent, pour garnir le foml des cercueils, un modf''de
d’amnlette different de cehii-ci et se rapprochant davanlage de la formide taoi-
que des precedents; mais il convient d’ajouter que celui dont nous donnons ici
la reproduction passe pour conferee la grace la plus pidcieuse, el qn’il
s’adresse pour cette I’aison a la partie la plus pieuse sinon la [)lus eclairee de la
population.

11 n’est pas douteux (pi’il soil redevahle de cette faveur au mystd’e (|iii
enveloppe les formules impenelrables qui se cachent sous ces caractd’es incon-
nus et sacres.', 'ocr', 'review', false),
(69, '44', 'https://archive.org/download/lerituelfunerair00dumo/page/n69.jpg', '44

REVUE INDO-CHINOISE

APRES l’eNSEVELISSEMENT

Les fils el les neveux disposent le corps dans le cercueil donl ils remplissent
les vides avec les habits du mort. Quand tout est en place, on prend un pigeon
blanc auquel on coupe la tele, el on asperge de son sang le cadavre enseveli. On
depose ensuite le corps du pigeon dans un coin du cercueil, avec un jeu de cartes
et un calendrier.

Le bonze appelle Tame el lui fail connailre que le corps repose dans le cer-
cueil, puis il dispose une table sur laquelle il place un bonnet de papier, un
plateau el une baguette odoriferanle. Afin de se concilier I’esprit Fa, qui s’esl
empare du cadavre (1), il lui fait des offrandes, lesquelles consistent en un
oeuf et un bol de riz, que Ton sert dans une lasse avec des baguettes.

Lesmembres de la famille dressent au-dessus de la table la banniere dont il a
ele parle plus haul, el xxnphwffn a trois pendentifs.

Les phwmi sonl d etroites bannieres qui portent chacune, brodee au centre^
une dharani transcrile en caracteres chinois ; elles sonl terminees a la partie
inferieure par des pendentifs de Irois couleurs, au nombre de qualre pour
les phiro’n purement votifs, et de trois seuleinenl dans les circonstances inor-
tuaires. Les quatre pendentifs sont en memoire des qualre Genies qui gardent
le nionde.

Au milieu de la table, on a place un tableau circulaire (fig. 38), qui comprend
24- caracleres cycliques sur chacun desquels on depo. e une sapeque, puis, lous

Pendant ce temps le bonze
prend un couteau el pratique sur
le cercueil trois enlailles, une a
la lete, une au milieu et une aux
pieds en disanl a chaque fois :

« Coupons, coupons les mal-
« heurs que le ciel nous envoie,
(( les moils obtiendronl la feli-
« cite. — Coupons, coupons les
(( malheurs que la terre nous
« envoie, les morls obtiendronl
« la renaissance celeste. — Cou-
(( pons, coupons les malheurs
(( que le bois nous cause, que les
« mediants s’enfuient dans un

(1) Ya est, (iisent les Aunainites, I’esprit qui s’empare du cadavre apres la mort et qui en
conserve le squelette apres en avoir devore les chairs. Pent etre est-il permis de voir i(u une
variation purement locale du role des Yakchas, demons qui, dans la mytliologie indoue, devorent
les hommes, ou des Yakciias Krityas, autre sorte de demons qui deterrent les cadavres.

les assistants s’agenouillent et pleurenl.

Fig. 38', 'ocr', 'review', false),
(70, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n70.jpg', 'PI. 6

r rrcnuvi ir la paroi ii', 'ocr', 'review', false),
(71, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n71.jpg', 'IIITULl. FUN£H.\', 'ocr', 'review', false),
(72, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n72.jpg', '', 'ocr', 'review', false),
(73, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n73.jpg', '', 'ocr', 'review', false),
(74, '45', 'https://archive.org/download/lerituelfunerair00dumo/page/n74.jpg', 'RITUEL PUNERAIRE DES ANNAMITES

45

(( autre pay?, les morls obtiendront une sepulture convenable, la famille vivra
« longtemps. »

Chacun doit alors repondre : (( Qu’il en soil ainsi pendant mille ans, qu’il
« en soit ainsi pendant dix mille ans ! »

LIBATION ET OBLATION AUX MANES DU DEFUNT

Le bonze, stiivi de la famille, fait Irois fois le tour du cercueil que Ton a place
au millieu de la maison, et Ton suspend des phiro’n aux cinq points cardinaux,
nord, sud, est, ouest, zenith (1).

Apres la Iroisieme procession, la famille se place de chaquecote du cercueil,
le Ills aine en face.

Un membre de la famille doit alors faire I’office de mailre des ceremonies
el commander a haute voix certains mouvements qui sont immediatement
executes.

II dit an fils ame : « Lavez-vous les mains ». — Puis : « Versez et
presentez ».

Les commandements reprennent :

« Agenouillez-vous ».

Le fils aine s’agenouille et les assistants allument des baguettes odorantes.

(( Levez-vous » .

(( Versez du vin ».

« Elevez le vin » .

Le fils fait I’oftrande du vin distille.

« Agenouillez-vous ».

II doit ecouter dans cette posture la lecture de formules ecrites sur des feuilles
volantes.

(( Prosternez-vous » .

« Relevez-vous » .

On brule les formules, puis on recouvre d’une piece d’etoffe un bol de riz que
I’on depose pres du vin sur I’autel des ancetres, et toule la famille pousse de
bruyantes lamentations.

Quand un chat passe par dessus le cadavre, on doit s’emparer de I’animal et
lui couper la tete, sans quoi il est a craindre que le cadavre se leve et se livre a
une course desordonnee jusqu’a ce qu’il se heurte a un obstacle qui rompe le
sortilege. Puis, on fait un petit cercueil dans lequel on place une reduction de
figure humaine, et on lie ce cercueil au moyen de sept tours de corde si le
mort est un homme, neuf tours si c’est une femme. On d(4it enterrer ce cer-
cueil avec celui du defunt.

(1) Pendant cette procession, le bonze doit toujours presenter le cote droit au cadavre; c’est
la Pradakchina brahmanique et bouddhique.', 'ocr', 'review', false),
(75, '46', 'https://archive.org/download/lerituelfunerair00dumo/page/n75.jpg', 'REVUE INDO-CHINOISE

4()

Peiidanl qne, pour ronjiii’erle malefice, on cherche a s’emparer du dial, le
bonze joini les mains el recile I’oraison snivanle ;

« Ontu, qne le ciel, la lerre, I’ean et le fen Inenl le chat, a ma voix, snr
(( nion oi''dre. La niorl nous a visiles celle annee, qne la morl resle cent ans
(( sans revenii''. L’afllirlion nons elreinl celle annee, qn’elle reste cent ans sans
« i''e])arailre. Le nialheni’ cruel s’est appesanli snr nons celle annee, pnissions-
« nons avoir en conipensalion cent annees de lionhenr. Pour une annee de
« Ironble pnissions-nons avoir inille annees de calnie. Qne celle famille soil
« henrense a perpelnile ».

Priere pour apaiser le ciel et la lerre.

« .le quilte le rnal pour revenir an bien, comine sije me changeais de
ft garcon en bile. .le ivnonce a mes errenrs et je cherche le bonheur dans la
ft vi’rile, je venx acqnerir le pins bant degre de saintete a I’exemple du
« Bonddha. »

« Onrn, vien dn da qxuwg Ihudc thvoc cimng nhu lai thanh bo tat son ha »

Priere pour absondie le morl de ses peches et eloigner le malheur de la
maison ;

Oum than thong than

Thong nhe niinh nhe

Suong him hoa khong ciing, son ha.

Oion hong dang ha ta ba ha, son ha (six fois).

Prid’e pour delivrer Fame du morl an cas on elle serait retenue par les
diahles. (Dn livre Luc-tri-lhan-lhong ^ ^ (''I).

Oxmx, ma ha da la ni
Ma ha ly bo lu ro he, soa ha.

Priere pour absoudre le morl des peches par les yeux, lesoreilles et la bouche.

Onm, hii hong hu hong cap toe cap toe, ma ha.

Nam mo a di da phdl (trois fois).

CKRKMONIES POUR l’eNSEVELISSEMENT DE CEUX QUI MEURENT DE MORT VIOLENTE

Tae par la foudre

Lehii qni menrt foudroye est victime de la vengeance dn ciel, il convient
de I''aire des sacrifices pour epargner a son ame de plus grands chatimenls.

(I) l.a fonnaissance ties six Uenies.', 'ocr', 'review', false),
(76, '47', 'https://archive.org/download/lerituelfunerair00dumo/page/n76.jpg', 'RITUEL FUNBRAIRE UES ANNAMITES

47

II laul prendre on pen de terre au milieu de la cuisine, de I’eaii an nord
de la maison, delayer la terre avec cetleeau et modeler nne figure linmaine que
Ton ensevclit avec le moil.

Le bonze trace en Fair deux figures ditcs des neuf dragons
(cu''ii long) en disant (1) :

« Le fracas de la foudre se repercule jusqu’aux dernieres limites
« des neuf cieux. »

Puis on se procure de I’eau puisee a un confluent, quand c’est
impossible on se contente de piiiser au milieu d’un fort courant;
on prend un ramean de carambolier, et on s’en sect pour asperger
de cetle eau la partie du corps toiichee par la foudre.

Le bonze prend un faisceau de 30 baguettes d’encens qu’il allume, et avec
cede lorche fumante il trace on fair la figure des neuf dragons, et deux signes
cabalistiques que les anna mites appellent Toe (Fig. 39).

Pendant ce temps le bonze doit dire : « Le Maitre de la foudre lance I’eclair.
« L’eclair eclale, sillonne le ciel et foudroie leshommes. Trinli-Minb Dai-De
« regne dans les neuf cieux (^), il est le maiire du feu et de la
tempele.

« La foudre eclate ;

« Elle embrase les quatre points du monde.

(c L’eclair vole,

« Lumineux comme les trois constellations.

« Piapide comme la pensee

« La foudre sillonne les cinq points cardinaux;

« Elle disperse tons les fantomes.

(( La foudre en un din d’oeil embrase le ciel.

(( Que le feu du del epargne les creaiures. »

Decapite

Il faut recoudre la tde au tronc; on prend ensuile un morceau de bois du
cote de I’est de la maison, on en fait un sabre que I’on place sur les pieds du
cadavre, lequel doit avoir la tde tournee vers le Nord. Le bonze alors etend le
bras vers la constellation de la Grande Ourse et dit :

(1) On renconlrera frequeninient cette expression: les neuf dragons, dans le cours de cet
ouvrage. O’est une allusion aux neuf dragons qui, lors de la naissance de Siikyaniouni, for-
merent dans les airs au-dessus de lui, avec leurs teles, coinnie un dais Iriomplial.

Les Annaniites les representent toujours ainsi dans le groupe religieux de la naissance du
Bouddha qui decore lous les sancluaires, el (|u’on appelle pour celte raison Oiru-long, les
neuf dragons.

(2) Bai-de, Einpereur supreme, c’est Indra; il a ici pour qualificatif Trinli-niinli, c’esl-a-dire
Lumiere pure.', 'ocr', 'review', false),
(77, '48', 'https://archive.org/download/lerituelfunerair00dumo/page/n77.jpg', '48

REVUE INDO-CHINOISE

« La naissance el la morl sont des etats contraires ; par I’ordre dii ciel cet
« liomme est morl an milieu du chemin. Suivez le vent, rapide comme la
« pensee ».

A ce moment on fail faire au cadavre Irois tours sur lui-meme el le bonze
reprend :

« L’arbre le plus robuste est brise par la tempete; Thomme est de meme
« renverse par le malheur. La separation disparait par la reunion, de la tele
« el du Ironc, de Tame et du corps. Que lous les malheurs disparaissent a
(( mon ordre, rapides comme la pensee.

Au moment de mettre le cadavre du decapite dans le cercueil, le bonze dit
encore :

(( A I’beure mao, du cole del’Est s’echappent les malbeurs.

« A rheure Ngo^ du cole du Sud, s’echappent les passions.

(( A I’heure Dan, du cotdde I’Ouest, s’echappe I’ignorance.

« A rheure Ti, du cote du Nord, s’echappe I’erreur. »

II prend une torche allumee, la jette a terre, et on place le cadavre dans le
cercueil.

TUE PAR UN TIGRE OU PAR UN SERPENT

On prend de la terre a la bifurcation de Irois cherains, on la recouvre de
papier jaune, on en fait un paquet lie avec du fil, et on met ce paquet dans
le cercueil. On se procure de I’eau puisee a un confluent, on en asperge le
cercueil, on prend un faisceau de 36 baguettes d’encens que Ton allume et
dont on se sert comme d’un pinceau de feu pour tracer dans Fair les neuf
dragons magiques.

Puis on approche le cadavre du cercueil et le bonze dit :

« Le tigre (ou le serpent) a tue un homme. Qu’il ne soil plus permis desor-
c( mais aux animaux feroces de nuire aux hommes honnetes et pieux. Que lous
c( les venins disparaissent de la terre, que lous les peches des hommes soient
« pardonnes, a ma voix, avec la rapidite de la pensee. »

Le bonze prend un baton, en frappe trois fois le sol du cote de I’Est; puis il
prend de I’eau dans sa bouche et la souffle sur le cadavre, que I’on met ensuite
dans le cercueil.

PHTISIQUE OU HYDROPIQUE

On doit couper avec un couteau les ongles des mains et des pieds du mort,
un peu de ses cheveux, faire un petit paquet du tout, I’envelopper de papier et
le lui mettre dans la bouche. Le bonze trace alors une amulette et dit :

« Le demon de la phtisie (ou de I’hydropisie) doit s’eloigner au plus vite
et delivrer le monde du fleau de sa presence. »', 'ocr', 'review', false),
(78, '49', 'https://archive.org/download/lerituelfunerair00dumo/page/n78.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

49

Puis il fait trois aspersions sur le oadavre que I’on transporte sous un rayon
de la lune en disant :

(( Les hommes naissent et meurent, la richesse et la noblesse sont des dons
« du ciel. Tu as ete la viclime du malheur mais par la mort tu rentres dans le
« fleuve d’or ; va vite, va vile, plus de mille ans s’ecouleront avant que tu
« renaisses. »

Au moment de I’enlerrement. on detruittous les objels qui onl appartenu au
malade puis^ on fabrique, en bois de pin, un petit cercueil dans lequel bn met
un paquet de douze lingots de papier d’argent, une feuille de bananier que Ton
a decoupee en figure d’homme et a qui on coupe la tete. On brule sous ce cer-
cueil du bois de cinq couleurs, on trace dessus des signes en forme de parafe
et des toe, et on enterre le tout avec le mort.

FEMMES MORTES EN COUCHES

On se procure du bois rouge que Ton fait bouillir pour obtenir sa teinture,
on verse cette eau dans un grand vase que I’on place sur la tete du fils on du
mari de la morte.

Le bonze, a trois reprises, appelle la defunte par son nom, et a chaque fois
il jette de I’eau sur I’image du cycle et sur le cadavre. Puis il se tourne vers
I’etoile Polaire et dit trois fois I’invocation suivante :

Thai at ciau kho thxhi ton.

Puis il brule une amulette en repetanl sept fois :

Own uy ly hong

On place ensuite Is cercueil hors des rayons de la lune et on trace aux qua-
tre angles la figure des neuf dragons. Au moment de I’inhumation on dessine
une amulette sur un papier que Ton brule en disant :

« Ce bua va suivre fame et lui servir de bouclier pour se defendre contre
les diables ».

SUICIDES PAR DES MOYENS DIVERS, ECRASES PAR DES VOITURES OU DES PIERRES

Il faut prendre de la terre a I’endroit ou ils ont ete tues^ et en faire trente
figures humaines que I’on placera sous leurs pieds, dans le cercueil. Puis, le
bonze prenant place a droite du cadavre et se tournant vers la Grande Ourse,
tracera en fair avec le doigt la figure des neuf dragons en disa^it :

« L’ame pent desormais se rendre a I’Est, au Nord, au Sud, a I’Ouest, aucune
voie n’est obstruee. »

Il faut avoir soin de tourner le visage du mort du cote oppose a la lune,
pendant tout le temps de fensevelissement.

Rituel funeraire

4', 'ocr', 'review', false),
(79, '50', 'https://archive.org/download/lerituelfunerair00dumo/page/n79.jpg', '50

REVUE INDO-CHINOISE

NOYE

Reunir duns un meme vase de I’eau de cinq provenances differenles et en
asperger le cadavre ; puis, le bonze, tenant a la main une torche allumee,
tracera en Fair la figure des neuf dragons en disant :

« II est mort sous les eaux, submerge par la vague du fleuve. Nous ordonnons
aux elements de ne plus faire mourir personne. »

TUE PAR UN RUFFLE OU PAR UN CHEVAL

Le bonze se place pres du cadavre, le visage tourne vers la Grande Ourse; il
frappe legerement la tete du mort avec un baton qu’il tient a la main, et dit:

« Mourir tue par un buffle (ou par un cheval) n’est pas une mort heureuse ;

nous prions Tho-ky it (0 Genie particulier de I’endroit ou cet
homme a ete tue, d’aller chercher fame pour qu’elle reprenne possession de
son corps. »

RITUEL DES EXORCISMES FUNERAIRES

Pour chasser un mauvais esprit d’une maison mortuaire, ou I’empecher de
retenir une ame au sortir du corps, il laut savoir d’abord quels aliments il
prefere et choisir le jour propice, car tout demon a un aliment favori et ne
pent etre exorcise que pendant un seul jour du cycle duodenaire.

Le jourTi "jr. — Favorable pour exorciser le diable Kho-khao ^4 Ce
diable est originaire du pays de Thanh, son poisson favori est la carpe. On
devra done prendre trente carpes et les deposer a la bifurcation de trois
chemins,

Lejour Siru •fi:. — Favorable pour exorciser le diable Trac-qui-thmo-ng-ma,
^ -t (2). Ce diable est originaire du chau de Ban, dans le royaume de
Ngo ; il etait neveu d’un roi feudataire de la Chine. Ses aliments preferes sont
le chien jaune, I’anguille et la carpe.

Lejour Dan ||[. — Favorable pour exorciser la diable Trung-tang-lien-tang,
S ^ ^ (3), originaire du royaume de Yen. Ce diable aime a manger le

chien noir, la carpe, le poulet jaune, avec des condiments.

(t) Tho-ky est un des trois personnages qui composent la triade domestique : Tho-dia
±*i , Tho-ky Tho-cong ±<^, qui sont les dieux lares des Annamites.

Tho-ky represente la terre, on lui donne I’apparence d’une femme ; Th6-dia passe egalement
pour etre le dieu du sol, mais il a plus particulierement sous sa surveillance les produits du sol,
les biens et les ressources de la famille ; Tho-cong est le dieu de la cuisine.

(2) Litteralement : Le Demon sur le cheval.

(3) Litteralement : Sepulcre du double deuil.', 'ocr', 'review', false),
(80, '51', 'https://archive.org/download/lerituelfunerair00dumo/page/n80.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

51

Le jour Mao m — Favorable pour exorciser le diable Thien-cau-cau-giao
(1). Ge diable est originaire du chau de Mftu, dans le royaume
de Trieu. II faut lui offrir des carpes et de la viande fraiche divisee en trente
morceaux.

Le jour Thin (J^). — Favorable pour exorciser le diable Cap-ciro’c-iro-ng-
sat (2). Ce diable est originaire du chau de Trinh, du royaume de

Tan ; il reside dans Tetoile Thien-qui Ma*no-la (3), il est neveu de la Grande
Ourse. Il faut lui servir de la viande de pore preparee avec les condiments
d’ usage.

Le jour Ti — Favorable pour exorciser le diable Khoi-ciro''ng-thu''o-ng-
ma (4''). Il est originaire du chau de Kinh, du royaume de So-,

il reside dans I’etoile Thien-dao-tong-larn. Il aime la chair du chien blanc,
I’anguille et la carpe.

Lejour Ngo — Favorable pour exorciser le diable Tram-phii-lien-tang
Il vivait autrefois dans le chau de Liwng, du royaume de Tan.

Il aime la chair du cochon janne assaisonnee avec les condiments d’usage.

Lejour Mui (^). — Favorable pour exorciser le diable Ngu-dao-ciru-kinh
(5). Ce diable est originaire du royaume de Tan, reside dans Tetoile
Thien-tung (6) ; il est neveu de TEmpereur blanc (bach-de), on Tappelle aussi
Ba-giada (7). 11 faut lui offrir de I’anguille, du chien blanc et du poisson
chuoi.

Lejour Than (^). — Favorable pour exorciser le diable Ho-sat-triing-
tang 11 est originaire du royaume de Lrro’ng, et reside dans

Tetoile Thien-de Ma-hir-la (8). Il aime la carpe.

Lejour Dau (M)- — Favorable pour exorciser le diable Hinh-ho-cau-giao
Il est originaire du chau de Ky, royaume de Trieu. Il reside dans

(1) Litteralement : Le dompteur du chien celeste.

(2) Litteralement : Le veloce assassin.

(3) Thien qid ou diable celeste, problablement une variante de khoi tinh, etoile voisine de la
Grande Ourse, personnifiee par un des acolytes du dieu taoique de la Litterature (Van-xiro ng). —
Ma-nd-la est manifestement un noni Sanscrit, peut-etre manuka.

(4) Kh6i-cu‘0''ng-thiro-ng-ma ; litt : le Kli6i-cu''0-ng surle cheval.

Khdi signifie le chef, et cieo-ng est une des quatre etoiles qui forment la tasse du Plongeur.
Ces etoiles sont habitees chacune par un dieu dont celui-ci serait le chef.

Ces quatres divinites ont le role de gardiens dans les temples bouddliiques : on les appelle
encore Kim-cu-o-ng, mais nous ne nous expliquons pas pourquoi une de ces divinites a ici le role
de demon.

(5) Litt. : Les neuf puits des cinq chemins.

(6) Litt. : Le plaideur celeste.

(7) Nom Sanscrit ; bay ana (?)

(8) Thien-de est le nom chinois dTndra ; Ma-hu-la est un nom Sanscrit qu’on pourrait rap-
procher de mahoraga. Les mahoragas sont des demons a forme de serpents.', 'ocr', 'review', false),
(81, '52', 'https://archive.org/download/lerituelfunerair00dumo/page/n81.jpg', '52

REVUE INDO-CHINOISE

le Thien-dao ou Chan-da-la (1). C’est le Ills de Long-Viro-ng ^ 3E (^), le roi
des eaux. II faul lui offrir de I’anguille.

Le jour Tuat (^). — Favorable pour exerciser le diable Trung-tang-lrung-
phuc Ce diable est originaire du chau de Giang, du royaume de

So-. II est neveu de Nam-tao qui habile Tetoile du Sud (3). II prefere comme
aliment le chien noir, la carpe et I’amande.

Le jour Ilo-i (^). — Favorable pour exerciser le diable Trung-thi-truyen-trdi
II est originaire du pays de Tru*, dans le royaume de Te. II ha-
bite I’etoile Thien-hy, ou G6n-gia-la (4). II prefere I’anguile blanche, la carpe
et le riz glutineux de couleur rouge.

Pour delivrer Fame au cas ou elle aurait ete saisie a la sortie du corps par un
de ces diables, il faut prendre trente-six lampes et les allumer a la bifurcation
de trois chemins, disposer sur un autel des barres d’or et d’argent en papier,
faire des libations de vin de riz et lire les invocations suivantes :

« Je me prosterne devant trois generations d’empereurs et cinq generations
de rois, les priant de proteger les hommes et de contraindre les cent diables
et les mille Genies infernaux d’obeir aux ordres de Phat,

« Le nomme X...., de tel village, tel canton, etc., est entre dans le sein de
Bouddha, mais son ame, quittant son corps, a rencontre un mauvais Genie
qui la retient captive.

« Nous apportons de For, de Fargent, des presents de toute sorte, du vin
savoureux, des mets delicats, et nous avons eleve un autel sur lequel nous
prions Fetoile Thai-tue de descendre pour temoigner de notre piete.

« Nous prions le Genie qui retient cette ame, et qui s’appelle 0oan-Huyen
(ou tout autre nom, il ne faut pas oublier de rappeler les circonstances
d’origine, etc., qui sont enumerees ci-dessus), de lui rendre sa liberte, et nous
le convions a venir s’asseoir a cette table et a partager ces aliments et ces
offrandes. »

« Nous brulons de I’encens, nous ofFrons de Farec et du betel a tous ceux
qui nous entendent, nous leur servirons a trois reprises du vin et des

(1) Thien-dao, la voie celeste. Nous n’avons pu identifier ce nom; peut-etre s’agit-il de la
voie lact6e qui, cependant, esttoujours appelee par les chinois le fleuve celeste ?cjef (Thien-ha)
ou ^ •/! (Thien-giang).

Chan-da-la parait etre la transcription chinoise du Sanscrit tchandra (?) mais ce mot n’est
pas un nom d’etoile ou de nebuleuse, les Tchandras sont des dieux qui habitent dans la Lune.
Il n’y aurait done ici, si notre transcription n’est pas erronee, qu’une adaptation locale comme on
en rencontre tant dans le bouddhisme chinois et dans le bouddhisme annamite.

(2) Litt. : Le roi des Dragons, en Sanscrit, nagaradja.

(3) Nam-tao (I’etoile du Sud), est la divinite qui forme, avec Bac-dau, (I’etoile du boisseau du
Nord) et Ngoc-hoang (I’Empereur de Jade), la triade supreme des taoistes. Nam-tao est a gauche
de Ngoc-hoang, il est charge de tenir le registre des naissances humaines. Bac-dau siege a sa
droite, il est charge du registre des deces.

(4) Mot Sanscrit : kanyala (?).', 'ocr', 'review', false),
(82, '53', 'https://archive.org/download/lerituelfunerair00dumo/page/n82.jpg', 'RITUEL FUNBRAIRE DBS ANNAMITES

53

aliments, nous leur donnerons tout Tor, tout I’argent, tous les objets precieux
qui sont sur cet autel. »

INVOCATION A l’eMPEREUR DE JADE (''NGOC-HOANG), ET A LAO-TSE (lAO-TU*) POUR LE

MEME OBJET

R Nous demandons aux grands maitres du Ciel, Thai-thiro’ng Lao-quan

et NgoC''hoang thq-o’ng-de, aEM±''t (1) de pardonner nos
fautes, de proteger cette ame, et d’etre favorables aux vivants pendant toute
la duree de ce cycle; nous les prions de chasser les diables... (suit I’enume-
ration des noms), de nous sauver des annees mauvaises, des mois et des jours
nefastes, d’eloigner de nous les mauvais Genies et de mettre les diables en fuite.

« Nous les prions enfin d’accorder au royaume cent mille ans
de prosperite. »

Quand Tame quitte le corps elle se rend immediatement devant
ses juges, mais elle laisse derriere elle un esprit qui garde le corps
et n’en sort qu’au bout de 60 jours. Si cet esprit, quand il sort,
rencontre un bomme dont la date de naissance coincide avec la

mdate du jour present, il penetre dans le corps de cet bomme qui
meurt de suite.

Cbacun des yeux est la demeure d’un esprit vital particulier;
celui de I’oeil droit est mMe, celui de I’oeil gauche est femelle. Si le
defunt a rendu le dernier soupir un jour pair, I’esprit de I’ceil male
|X-M reste dans son cadavre et I’autre s’en va; c’est le contraire quand
le deces a lieu un jour impair.

L’esprit de I’oeil, qui quitte la maison mortuaire, penetre par les
yeux dans le corps de la premiere personne qu’il rencontre et
determine chez elle de graves maladies, le plus souvent la folie.
On s’en preserve en portant sur soi I’amulette ci-contre (Fig. 40).

M

Ilia

Fig. 40.

PRIERE SANSCRITE POUR DELIVRER l’aME DE L’eNFER PHA DIA ^ ^ (2).

La legende chinoise qui I’accompagne s’appelle aussi la priere dela grande
ablution occipitale

Elle est irnprimee en noir sur des feuilles de papier rouge dont les dimen-
sions varientde 0.25 centimetres a 1 metre. Le modele tres reduit que nous
donnons ici (Fig. 41) comprend la formule du plus petit format ; cette formule
est plus compliquee sur les grands formats.

Sur les cotes, deux longues lignes verticales en chinois donnent les noms
de six des dieux protecteurs du Bouddhisme que les Annamites appellent

(t) Ngoc-hoang ; I’Empereur de Jade, divinite supreme des taoites, sa statue se rencontre,
avec celle de ses deux acolytes (voir note 3, page 52) dans tous les temples (cliua) du Tonkin.
(2) Litt. : L’enfer destructeur.', 'ocr', 'review', false),
(83, '54', 'https://archive.org/download/lerituelfunerair00dumo/page/n83.jpg', '54

REVUE INDO-CHINOISE

Kirn-ciro-ng Ce nom est la traduction chinoise du Sanscrit vadjra qui

signifie la massue. Get attribut est particulier a Indra considere comme dieu
du lonnerre; il represente les foudres du Zeus grec. Les bonzes et les sorciers
annamites se servent, comme d’un sceptre rituel, du vadjra qu’ils appellent :
duy dong, marteau de cuivre ; ils le tiennent a la main et le dirigent de divers
cotes pendant les prieres et les ceremonies d’exorcisme ; cette pratique fut
introduite en Chine et de la au Tonkin par les adeptes de Tecole Yogatcharya (1).

Les six noms inscrits sur la priere, sont :

Thanh trie lai him aeonig ;

Hoang tuy cdu kirn cieo''ng ;

Xich tlianh hda kim ciaang ;

Tie hien than kim cieang ;

Bach itnh thuy kim civoaig ;

Binh trie tai kim cwoiig ;

Bgi than Iwc kim civo-ng.

La parlie de la priere dont les caracteres sans-
crits sont disposes en cercle se lit ainsi ; d’abord
le caractere du milieu, omw, ensuite le caractere
qui se Irouve immediatement au-dessous sur la
ligne circulaire, puis, en suivant de gauche a
droite ; ma ni bat nap la nhap pha la bat la
ma du ya horn bo lam ma ni bat nap la vi Iw
la ma ha mdu nai la.

La seconde partie de la priere, formant quatre
lignes verticales, se lit de haul en bas et de droite
a gauche.

(1) Les bouddliistes comptent trente six Tliien-cu-o''ng dans les grandes etoiles, mais les
(jualre etoiles qui torment la tasse du Plongeur sont specialement appelees Thien-ciro-ng, et
les quatre gardiens appeles les quatre grands Kim-cuo-ng, places sous le portique des temples
bouddhiques, sont les dieux qui resident dans ces etoiles. 11s ont chacun le visage d’une couleur
ditferente des autres : rouge, vert, blanc et noir (W. Williams). Kim-cuo''ng est encore le nom
du dieu porteur de la massue de diamant ou vadjra, qui est le sceptre d’lNDRA, et en meme
temps la masse d’arme dont il se sert pour exterminer les ennemis du bouddbisme. (Voy. Eitel,
Sanscrit Chinese dictionary, art. vad.irapani).

« 11 y eut, dans les anciens temps, un roi qui donna le jour a mille fils et a deux de plus.
Les mille premiers atteignirent egalement au rang de Bouddhas, et toutes leurs pensees se
rapportaient au perfectionnement de la doctrine. Mais les deux plus jeunes ne la connaissaient
pas. L’un des deux lit un vmu : « Si mes mille freres aines accomplissent la loi, s’ecria-t-il,
puisse-je devenir demon pour les atlaquer et leur nuire ! ». L’autre, au contraire, demanda
d’etre un guerrier en etat de les defendre. C’est ce dernier qui devint Kin-kang (Kim-cu-O’ng).
II commande a cinq cents Ye-cha (Yakshas) et autres genies, qui tous sont de grands Bodlii-
sattwas. II babite avec eux sur le sommet des monts les plus eleves, et tous ensemble sont
les |)rotecteurs de la loi des mille Bouddhas du Kalpa des sages, c’est-a-dire de la periode
acluelle. » (Foe-koue-ky ; trad. Abel Bemusat, Klaproth et Landresse, op. cit. p. 140, note).', 'ocr', 'review', false),
(84, '55', 'https://archive.org/download/lerituelfunerair00dumo/page/n84.jpg', 'RITUEL PUNBRAIRE DES ANNAMITES

55

Oumma nilo bat la;

Oum pha mo mdu clia tat de nam tat ma ha tarn man hai kho chi mm ;
Oum can khiel nang pha ba tat de li de li hom.

DERNIERE VISITE

Geux qui viennent rendre au mort une derniere visite
doivent etre vetus de blanc ; ils se prosternent deux fois
devant le cercueil en proferant trois gemissements :

« Ho, ho, ho ! ! ». — Le chef de la maison rend le salut en
se prosternant s’il est le fils du defunt, ou en s’inclinant seu-
lement s’il est un collateral ou tout autre parent.

II est d’usage que la famille reponde aux presents faits aux
morts par I’envoi de quelques gMeaux le jour de I’enterre-
ment. II est permis aux amis du mort de collaborer aux frais
de ses funerailles.

Geux qui ont, dans la journee, fait une visite ou porte des
presents a un mort doivent, pendant cette journee, s’abstenir
de tout plaisir. II est trois categories de decedes auxquels
il n’est pas permis de faire des offrandes : les suicides, les
noyes par accident, et ceux qui ont ete tues par la chute de
leur maison.

Les femmes ne peuvent offrir de presents de funerailles que
dans les limites de la province qu’elles habitent.

Quand un bonze se rend dans une famille pour presider a
des funerailles, si le defunt, homme ou femme, est mort
« dai so y> c’est-a-dire a un age comprenant une ou

plusieurs dizaines d’annees revolues, comme 10, 20, 30 ans,
etc., I’esprit du mort vient se poser sur sa tete et y demeure
pendant toute la duree de la ceremonie. II n’a rien a craindre
si le defunt est mort «. lieu so » c’est-a-dire a un age

intermMiaire, comme de 21 a 29 ans, de 31 a 39 ans, etc.

Quand le bonze sent I’esprit du defunt se poser sur sa tete,
il doit, pour s’en debarrasser, tracer sur un
papier mince, a I’encre noire ou rouge, la figure
suivante qu’il collera, a I’insu de tout le monde,
sur la figure ou sous la plante des pieds du
mort (Fig. 42).

Il doit de plus porter sur lui, suspendu a un
cordon de coton, un bua peint sur un morceau
d’etoffe (Fig. 43).

aBB
0 B H

ca

Fitf. 42.

Fig. 43.', 'ocr', 'review', false),
(85, '56', 'https://archive.org/download/lerituelfunerair00dumo/page/n85.jpg', '56

REVUE INDO-CHINOISE

PRIERE AU GENIE GARDIEN DE l’aME

« Nul ne peut se soustraire aux decisions du Giel, et si puissant qu’on soit on
ne peut eviter la mort.

« L’inhumation selon les rites et les sacrifices aux manes prouvent la piete
filiale. Le Ills pieux (un tel) a la tete de toute sa fairiille, vient prouver sa
reconnaissance envers son pere (ou sa mere) en sacrifiant a gia
alin qu’il protege et accompagne fame de son pere dans quelque endroit
ou il lui plaira de se rendre, riziere, montagne ou foret, du cote du Nord,
du cote de fOuest, du cote du Sud.

« Le bienfaits de Sur gia se sont etendus sur le monde entier, tous les
hommes ont ressenti I’heureuse influence de sa protection, sa puissance egale
celle de la montagne et du lleuve. Qu’il nous soit permis de lui offrir des
aliments et des presents. »

Pendant cette oraison le bonze, tenant a la main une baguette d’encens
allutnee, trace en fair avec cette baguette fumante des signes en forme de
virgule et de spirale, de bas en haut et de haul en bas.

EVOCATION DES AMES

Premiere formule

« Pendant la vie les esprils sont enchaines a la terre; apres la mort ils
remontent au Giel et fame se rend au lleuve d’or (2). Les tenebres sont
epaisses, fame erre et ne voit rien, fappelle-t-on, elle se dirige vers la
voix .

« Voici que le nomme (un tel), fils pieux, reconnaissant envers son pere qui
fa procree, envers sa mere qui, pendant dix lunes, a porte le fardeau pesant
dans son sein, vient repandre des larmes; sa pauvrete ne lui permet pas
d’apporter des prfeents en rapport avec la puissance de son amour filial, il
supplie I’ame de son pere (ou de sa mere), de s’incorporer dans le minh-
tinh (3), et de prendre sa part des pauvres aliments qui sont ici sur cet
autel. »

(I) Sii-gia signifie litleralemeiil : un qui est envoy e c’esl-a-clire ; le delegue, gardien et
guide de I’ame.

(!2) Les Annamites entendent par fame le moi imperissable et subtil qui transmigre et porte,
dans ses renaissances successives, la peine ou la recompense de ses actions (Karma). L’esprit,
ou plutot les esprils, car certains dogmatistes en comptent jusqu’a sept, sont les esprits vitaux
des sens, les perceptions nerveuses, distincts de la raison ; les uns gardent le cadavre apres
la mort, les autres se repandent dans I’espace, et torment les fantomes, les « ma ».

(3) Le minh tinh est la piece d’etofle en forme de banniere que Ton a confectionnee au
moment de I’ensevelissement, sur laquelle sont ecrits les noms et qualites du defunt, que
Ton placera en aTant du cortege pendant I’enterrement, et qu’on enterrera avec le cercueil.', 'ocr', 'review', false),
(86, '57', 'https://archive.org/download/lerituelfunerair00dumo/page/n86.jpg', 'RITUEL FUNERAIRE DES ANXAMITES

57

Le fils, a ce moment, doit appeler a haute voix le genie Banh-kieu
et saisir la corde du minh-tinh dans lequel I’S^me vient de penMrer.

Deuxieme formule

« La vie et la mort sont des etats fort differents, comme I’am el le diro-ng (2),
el tout aussi incomprehensibles.

(( Sans la permission de Phat, il esl impossible de determiner Tame a se
rendre a I’e vocation.

« La fumee d’une baguette d’encens penetre jusqiie dans le royaume de
Phat; le son du mo (3) rassemble les ames et les esprits; si Tame est aux
enfers, il faut agiter le drapeau Chieu-hon (4) a trois reprises.

« Voici que le nomme (un tel), reconnaissant des soins qu’il a re(jus de ses
parents qui Pont nourri pendant son enfance, lui ont donne des vetements
et line maison, vient faire le sacrifice^ offrir les presents et evoquer leur
ame. Les traits de leur visage ont disparu, le son de leur voix s’est eteint,
ainsi le vent d’automne fait tomber les feuilles des arbres, et les papillons
vus en songe ne laissent aucune trace, mais leur souvenir est toujours vivant
dans son coeur, et nous prions Sir-gia de conduire leurs ames sur cet autel. »

A ce moment le fils doit appeler de nouveau Banh-kieu et faire un noeud
a la corde du minh-tinh.

Troisieme formule

« Les montagnes et les fleuves rendent la distance immense, les jours
et les nuits sont tristes dans le Tuyen-dai ^ ^ (5). L’ame le matin suit
la pluie, et le soir elle erre derriere les nuages, chassee par le vent sur les
collines ou vers la mer. L’ame s’eleve, les esprits s’abaissent. L’ame plane
dans le ciel, les esprits rasent la surface du sol. L’ame est on ne sail ou.
L’ame n’entend-elle pas revocation?

(1) Banh-kieu : etre mythologique au sujet duquel il existe plusieurs versions. Il aurait atteint
une fabuleuse longevite puisque, lors de ravenement de la dynastie des Yin, 1123 avant J. C.,
il avail 767 ans. Il se nourrissait de poudre de perles fines. Selon une autre legende il serail
une des incarnations de Lao-tse (Cf. Mayers). Il etait deja legendaire du temps de Confucius,
le sage dit quelque part : « Je me compare parfois moi-meme au vieux Pang (Banh, en
prononciation annamite) (cite par W. Williams). Les Annamites ne sont pas tres fixes sur
son role dans les ceremonies funebres, il apparait qu’ils ne le considerent que comme un
dieu de longevite,

(2) Am-diro-ng ; les deux principes opposes, createurs de toute chose.

(3) Mo ; c’est une piece de bois evidee, cylindrique, de la forme d’un gros grelot, sur
laquelle frappent les bonzes pour scander les dliaranis. (Voy. p. 27, note 1).

(4) Chieu-hon signifie : pour appeler I’dme ; c’est un petit drapeau que Ton agite pour faire
revenir dans la maison Tame de ceux qui sont morts au dehors.

(5) Tuyen dai; litt. : le plateau sourcilleux ; c’est I’Elysee des bouddhistes tonkinois.', 'ocr', 'review', false),
(87, '58', 'https://archive.org/download/lerituelfunerair00dumo/page/n87.jpg', '58

REVUE INDO-CHINOISE

« Le nomme (un tel), les yeiix noyes de larmes au souvenir de ses parents et
de leurs bienfaits, vastes comme le ciel et la terre, se jette dans la poussiere
et conjure leurs ames d’entrer dans le minh-tinh.

« Si rintelligence est la barque, la purete du coeur est I’aviron; le fils
s''efforcera de conduire la barque au milieu du fleuve, de ramer sans cesse
et sans tourner la tete jusqu’au rivage de la sagesse supreme.

« Que les esprits se dispersenl et que fame remonle au Ciel, comme la
lime claire et brillante, qui s’eleve dans le firmament. »

A ce moment le bonze place le minh-tinh sur le cercueil, puis il prend
un miroir pour faire la ceremonie dite de Vouverture a la lumiere
(khai-quang).

Le bonze, tenant en main le miroir et lui faisant projeter un rayon lumi-
neux sur le cercueil, dit :

(( Ouvrez les yeux de fesprit.

(( Ouvrez les oreilles de fesprit.

« Ouvrez le coeur de fesprit.

« Ouvrez I’intelligence de fesprit.

(( Qu’il soil permis a fame de percevoir les splendeurs eclalantes du ciel,
et de se transporter au dela des astres lumineux. »

« Nam mo a di da phdt » (3 fois).

DHARANl POUR OUVRIR A LA LUMIERE :

(L’esprit des yeux).

(( Nam mo dai tia da hi quan the dm bo tat

(L’espril des oreilles).

(( Nam mo v6 twang cue tw dai khong vwong bo tat

(L’esprit de la langue).

Nam mo vd thdnh than tinh quan dm bo tat.

(L’esprit du nez).

« Nam mo v6 the quang dai vien man dac van thu bo tdt.

(L’esprit du coeur).

(( Nam mo vd sac time tarn than tu tri kim ewang bo tdt.

(L’esprit de la pensee).

« Nam md tinh bdn phong thap dao hoa quang di da.

« Nam mo les Bouddhas des dix parlies superieures (de fespace).

(( Nam md les Bouddhas des dix parties inferieures.', 'ocr', 'review', false),
(88, '59', 'https://archive.org/download/lerituelfunerair00dumo/page/n88.jpg', 'RITUEL FUNBRAIRE DBS ANNAMITES

59

(( Nam mo les Bouddhas des dix parties intermediaires.

(( Oum, clat diet tha y da ly, soa ha.

(( Oum, ao a hong hat, soa ha.

(( Nam mo a di da phgt (trois fois).

11 est permis de conserver le cadavre d’un parent jusqii’a ce qu’on ait
reiini I’argent necessaire aux fimerailles; on enterre alors le cercueil dans le
sol meme de la maison. On cite a Hanoi one femme qui fut ainsi conservee
un an et dont les funerailles, apres ce temps, furent magnifiques. Inutile
d’ajouter que le Protectorat ne tolere plus cette coutume dans les villes
habitees par les Francjais, et que les cadavres doivent etre enlevcs dans les
quarante-huit heures. On verra, du reste, par les textes de loi que nous avons
reunis dans I’appendice du present ouvrage, que le code indigene a des dis-
positions speciales contre les personnes qui different trop longlemps les
inhumations. Ajoutons que ce sentiment du legislateur annamite n’a pas ete
inspire par le souci de I’hygiene publique, mais seulement par la crainte de voir
le cadavre expose a souffrir de la negligence des parents, ou a se perdre.

En cas de sursis a I’enterrement, et an moment de descendre le cercueil
dans la fosse creusee an milieu de la chambre, le bonze, doit dire la priere
SLiivante ;

« Les deux principes am et dmo-ng sont les origines de la loi imiverselle ;
la vie et la mort sont deux etats dissemblables. Quand Phomme est vivant,
il reste a la maison et pourvoit aux besoins de sa famille. Quand il est mort,
on le confie a la terre, qui devore sa substance perissable (1).

« De meme qu’il y a la maison interieure et la maison exterieure, il y a la
fosse interieure et la fosse exterieure.

« A la naissance, on quitte le milieu humide et chaud pour entrer dans le
milieu sec et froid; a la mort, on quitte la terre immonde pour entrer dans
le Ciel pur.

« La maison est convenable, qu’il nous soit permis d’y conserver votre
cadavre jusqu’au jour des funerailles. Si Forage gronde an dehors, si la
foudre eclate, si les eclairs sillonnent les images noirs, si les coqs chantent
et les chiens aboient, votre ame n’aura rien a craindre.

« Vous ne serez expose ni an vent ni a la pluie torrentielle, vous reposerez
en paix au milieu de notre maison, et vous serez temoin de nos joies comme
de nos douleurs. ''»

One maison dans laquelle un deces vient de se produire est ouverte, dans
loutes ses parties, aux legions des diables et des esprits errants et malins,
pour Pen preserver il faut recourir a Pefficacite des bua suivants.

(I) On voit, par cette phrase, que les Annamiles adniettent seulement comme une fiction ie
role du demon Ya, ((ui devore les chairs du cadavre. (Voir page 44, note 1).', 'ocr', 'review', false),
(89, '60', 'https://archive.org/download/lerituelfunerair00dumo/page/n89.jpg', '60

REVUE INDO-CHINOISE

BUA POUR SUSPENDRE AUX QUATRE POINTS CARDINAUX DE LA CHAMBRE MORTUAIRE

Fig. 48. — Ruapour
placer dans la gran-
ge afin de proteger la
provision de paddy.

a rendu le dernier
soupir.', 'ocr', 'review', false),
(90, '61', 'https://archive.org/download/lerituelfunerair00dumo/page/n90.jpg', 'RITUEL FUNERAIRB DES ANNAMITES

61

Fig. 55. — Biia pour Fig- 56. - Biia pour

placer sur la portc coller sur les pilons

principale. ^

l-LI

k<l

/

Fig. 54.— Biia pour
placer sur les solives

Fig. 57. — Biia pour
coller a I’iat^rieur
de la chambre mor-
tuaire.', 'ocr', 'review', false),
(91, '62', 'https://archive.org/download/lerituelfunerair00dumo/page/n91.jpg', '62

REVUE INDO-CHINOISE

PRATIQUES COMPLEMENTAIRES POUR INTERDIRE AUX DIABLES L’ACCES DE LA MAISON

MORTUAIRE

00

§0
0 0

Fig. 58.

Protection de la partie Est

Prendre un morceaii de fer du poids de 17 livres et le
suspendre a I’Est de la maison le matin du jour canh-lan

Protection de la partie Quest

Prendre trois livres de cendres de bois, et les suspendre
a I’Ouest de la maison le matin du jour giap-at 21*)-

Protection de la partie Sud

Prendre un seau d’eau dans un puits silue au Nord, et
le suspendre au Sud de la maison le matin du jour nham-qui

Protection de la partie Nord

Prendre de la terre sur une tombe et la suspendre au Nord
de la maison, le matin du jour binb-dinh T)*

On doit de plus placer a cote de chacun de ces objets un
bua trace sur une planche de bois de pecher (Fig. 58).

Lorsque le deces se produit a I’un des jours consacres aux
diables dont nous avons donne les noms, au chapitre des
exorcismes, il est a craindre qu’un second deces ne survienne
dans la I''amille pendant le cours du meme mois ; un double
deuil dans ce cas se nomme trung

Pour eviter ce malheur, on confectionne un petit cercueil
de sept pouces de longueur, en bois de pin, on place a I’in-
terieur 27 feuilles d’arbre prises dans un cbemin abandonne
(tiQt-lo), sur chacune desquelles on a prealablement ecrit une
formule speciale et differente selon le mois dans lequel on se
trouve, et on place ce petit cercueil aupres du mort, dans le
grand cercueil.

De plus, on ecrit sur un papier le mot Han-tin (1)

(1) Han-tin est un des trois heros ^ de la fondation de la dynastie des Han. II vivait
en 196 avant J.-C. — L’histoire de ce prince fut tres mouvementee : depossede de I’heritage
paternel, il fut reduit par la misere a s’alimenter des poissons qu’il pechait dans les fosses
du chateau de ses ancetres. Une bonne femme, qui faisait rouir son lin dans le meme endroit', 'ocr', 'review', false),
(92, '63', 'https://archive.org/download/lerituelfunerair00dumo/page/n92.jpg', 'RITUEL FUNERAIRB DES ANNAMITES

63

qui est le nom d’un guerrier du regne de Gao-to ^ de la dynastie chinoise
des Han, on trace a cote le signe suivant (Fig. 59) :

On enveloppe ensuite celte formule dans un papier
rouge, avec doiize des meilleures drogues de la
pharmacopee annamite ; on place le lout dans la
gueule d’un poisson que I’on enterre sous la porte
principale de la maison.

Quand les formules sont ecrites sur les feuilles
d’arbre, on prend un jeune coq blanc, on lui coupe
la tete et on I’enterre au chevet de la fosse. Ou bien
encore on prend le sang d’une anguille jaune, le
sang d’un jeune coq blanc et le sang d’une tortue,
on y delaye de la couleur rouge et on s’en sert pour
peindre le bua de la fig. 60 qui est tres efficace.

Oraisons pour la levee du corps

« Le principe am et le principe diro-ng, en se
reunissant et en combinant leur action, produisent
toutes les choses perceptibles a nos sens. Les
diagrammes kham et ly, en se reunissant, produisent
line statue.

(( II a coiffe le turban de ceremonie, revetu la robe brodee de phenix.
Dans le cercueil il fait bien sombre.

« II s’abreuve a I’eau du vase d’or, pendant deux cents jours il ne verra pas
la couleur du ciel, et seulement quand dix generations se seront succedees il
montera au sejour des esprits.

« G’est aujourd’hui le jour de I’inhumation, la mer du Nord est ouverte, la
nuit s’acheve, le soleil va paraitre. Le cercueil depose dans la maison depuis
(tant de jours ou de mois), va etre transporte ala fosse. Que tous les vers s’eloi-
gnent ! Que les mauvaises odeurs disparaissent ! Que le roi des Genies ouvre la
porte du cote de la sepulture ! Qu’il envoie ses gardes et ses serviteurs battre le
tambour, faire flotter I’etendart et preceder le cadavre !

« Le bonze va conduire le cercueil ; ne craignez rien mais marchez avec
prudence. L’etoile Thien dire ^ (1) brille au-dessus^ I’etoile Cat tinh

eut pitie de lui et le secourut. Il se fit soldat et conibattit si heroiquement que I’empereur
Cao-to lui restitua une partie de ses biens, eriges en principaute.

Denonce secretement par la malveillance il tomba en disgrace, fut arrete, juge et absous.
Accuse une seconde fois devant I’Empereur il fut incarcere de nouveau et, finalenient, execute.
Cf. VV. F. Mayers. — Chinese readers manual, op. cit.

(1) L’etoile de la Vertu celeste.', 'ocr', 'review', false),
(93, '64', 'https://archive.org/download/lerituelfunerair00dumo/page/n93.jpg', '64

REVUE INDO-CHINOISB

Fig. 60.

R ^ (1) brille au-dedans, Tame peut monter au
Ciel, les descendants du mort obtiendront de vivre
dans I’abondance. »

Le bonze prend alors un couteau, il aspire I’air dans
la direction de I’Ourse du Nord (bac dau 4Ij
et, soulevant le couvercle du cercueil, il dit :

(( Ouvrez la porte du Ciel, fermez la porte de la
Terre; que Tame s^eleve au-dessus du chemin des
demons et monte dans les regions pures. Que tous
les animaux cruels soient extermines, a ma voix, sur
mon ordre, avec la rapidite de la pensee. »

Le bonze, tenant toujours le couteau a la main,
continue :

(( La montagne de C6n-16n produit

des pierres et de la terre (2). Void le glaive qui
coupera les cheveux que Ton olFrira comme un gage
de reconnaissance et de piete fdiale. Gelui qui observe
la piete fdiale obtiendra tous les bonheurs. Son ame
parviendra au royaume du Bouddha, ses descendants
deviendront riches et nobles. »

Oraison

« Je salue les cinq rois des cinq points de I’espace,
le Genie du foyer (Tho-cong ± M le Genie de
la terre (Tho-dia i les Genies des nuages
(Tho-van dt ^), de la pluie (Tho-vu i ^), des
montagnes (So-n-than Uj 1$), des eaux (Thuy-than
Je salue le Dragon bleu, le Tigre blanc, le
Moineau rouge et le Guerrier noir.

« Je leur annonce que le nomme X..., dont les
parents s’appellent X... et X..., est mort, et que
le lieu de sa sepulture n’est pas encore determine.

( 1 ) L’eloile de la Prosperite.

(2) (;6n-l6n est le noni d’une liaute montagne du Tibet ou, dit-on, le tleuve Jaune prend sa
source. On appelle encore Con-Ion la chaine peu connue des Koulkoun qui s’etend entre le
desert de Gobi et le Tibet. Les Annamites donnent le meme nom a la baute muraille calcaire
qui s’eleve dans le phu de Thong-boa de la province de Thai-nguyen, et se prolonge a droite
et a gauche depuis le chau de Bach-thong jusqu’a la province de Tuyen-quang. Dans le
domaine religieux, le mont Con-Ion est, par excellence, le pays des Esprits et des Genies. 11 est
si eleve, disent les ecrivains chinois, que lorsque le soleil I’eclaire d’un cote il fait clair de
lune de Tautre cote.', 'ocr', 'review', false),
(94, '65', 'https://archive.org/download/lerituelfunerair00dumo/page/n94.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

65

Le geomancien va choisir un lieu favorable qui s’etende a I’Est vers le domaine
du Dragon bleu, a I’Ouest vers le domaine du Tigre blanc, au Sud vers le
domaine du Moineau rouge, au Nord vers le domaine du Guerrier noir, au-dessus
jusqu’au firmament^ au-dessous jusqu’aux eaux profondes, et nous y laisser
creuser une fosse qui sera la derniere demeure du mort. Son ame jouira ainsi
de mille ans de tranquillite, ses descendants seront prosperes, ses fils recon-
naissants offriront de I’encens aux Genies.

(( \oici que j’ai souleve le couvercle du cercueil; que I’ame du defunt monte
au Giel !

« Voici que Ton va enlever le cercueil; que tons les diables disparaissent !

« Voici que le cercueil francbit la porte de la maison ; qu’une posterite de
huit cents ans soit acquise au chef de la famille !

(( Que la famille royale jouisse des cinq bonheurs ! que la dynastie se per-
petue pendant mille ans ! »

Quand le cercueil est dehors, le bonze ajoute :

(( L’eau venue d’une seule source se precipite de tous les cotes et s’etend
partout. La combinaison des cinq elements produit les dix mille etres. La
lumiere du puits d’or s’eleve jusqu’a la Voie lactee, Tame est debarrassee de
ses souillures, sa purete reprend son eclat. Bonheur et longevite a ses descen-
dants ! »

Oraison sanscrite pour I’ascension de Tame au Giel.

« Nam mo a di da ha ya da.

(( Tha ya da ya ya dia ya tha.

« A ry ly da ban con,

(( A ry ly da tat dan ba con.

« A ry ly da con gia, Ian da.

« A ry ly da con gia Ian de.

« Gia ry nhi gia gia

« Ya chi da gia U, xa ba ha. »

INHUMATION

Le jour et Theure de I’inhumation sont determines a I’avance par le bonze,
qui consulte a cet efifet des tables speciales de jours et d’heures fastes et ne-
fastes. Les details du cortege onl ete minutieusement regies etont fait I’objet
d’un contrat avec un entrepreneur de pompes funebres. II est des funerailles
qui coutent des milliers de piastres, et d’autres qui ne coutent que quelques
ligatures. La plus basse classe coute six ligatures, soit environ 2 francs 50 de
notre monnaie ; on pent avoir des funerailles decentes pour 30 ligatures, soit
une quinzaine de francs. II y a, a Hanoi, quatre entrepreneurs indigenes de

Rituel funiraire 5', 'ocr', 'review', false),
(95, '66', 'https://archive.org/download/lerituelfunerair00dumo/page/n95.jpg', '66

REVUE INDO-CHINOISB

pompes funebres, lesquels se chargent de fournir lout ce qu’il faut, ^ I’excep-
tion des porteurs, qu’on appelle do tuy ^ (1) et des musiciens, dont

I’engagement est I’objet d’un contrat special avec d’autres industriels.

ll est d’usage de faire, la veille de I’enterrement, un grand repas auquel on
convie tons les membres de la famille et les amis intimes, lesquels font leurs
compliments dc condoleance {dieii tang).

Quand le jour est arrive, les differents groupes symboliques ou votifs qui
doivent figurer dans le cortege se placent dans I’ordre riluel aux abords de la
maison, sous la direction d’un maitre des ceremonies assiste, selon I’impor-
lance dii convoi, d’un ou de plusieurs agents charges de maintenir I’ordre
dans le defile des groupes.

On congoit qu’il est des funerailles d’une infinite de classes; le nombre des
porteurs, des pleureurs, des comparses de toute nature qui doivent figurer
dans les groupes allegoriques, le nombre et la ricbesse des objets votifs, des
symboles, des autels portatifs et des accessoires d’apparat sont en raison de la
fortune du defunt et de sa position sociale.

L’enterremenl le plus pauvre comprend les quatre ou six porteurs, et c’est
tout. Les funerailles d’un haul dignitaire, ou du chef d’une famille ires riche et
Ires puissante dans le pays peuvent atteindre a des sommes considerables.
Nous allons decrire un tres riche cortege et etudier chacun des groupes qui le
composent.

Pour aider a I’intelligence du texte, nous donnons en meme temps une serie
de dessins annamites representant un cortege complet de funerailles; I’artiste
a pris pour modele celui d’un richissime marchand de soie mort en 1877, et
enterre a Hanoi; il se nommait Cong-Sung. Son frere, Nguyen-tm-Gian, ires
savant leltre mort depuis quelques annees occupait, en 1887, la charge de
long doc de Bac-ninh.

Quand le cercueil sort de la maison, les porteurs doivent observer de ne le
mouvoir qu’avec les plus grandes precautions et de rigoureusement lui con-
server, quels que soient les obstacles et les difficultes qui se rencontrent, la
position horizonlale. Une tasse d’eau est placee dessus, parmiles objets rituels
dont nous donnerons I’enumeration en son lieu et place; il nefaut pas,au cours
des manoeuvres necessitees par le transport, qu’une seule goutte de cette eau se
repande sur le cercueil. Si les porteurs arrivent sans encombre au lieu de la
sepulture, on leur fait une distribution de sapeques. Dans certains cas la prime
promise est suspendue aux brancards du catafalque afin d’entretenir i tout
instant, chez les interesses, une salutaire emulation. Nous avons vu trans-
porter ainsi, de Hanoi a Hue, le cercueil du regrette vice-roi Nguyen-hiru-Uo ;
on nous a d’autre part affirme, ce qui nous parait tout a fait invraisemblable,

(1) B6 tiiy, c’est-a-dire ceux qui suivent, ou plutot se conforment aux (signaux de I’or-
dormateur).', 'ocr', 'review', false),
(96, '67', 'https://archive.org/download/lerituelfunerair00dumo/page/n96.jpg', 'RITUl^L FUNERAIRE DES ANNAMITES

(17

qii’iin gros commergant chinois de Gho’-lo’n, etant morl au cours d’un voyage
d’affaires en Chine, son corps aurait etc ainsi transporte par terre, a Iravers
loule rindo-Ghine et avec les memes precautions, de Canton a la plaine des
tombeaux on it avait sa sepulture de famille.

Quand le defunt est un homme marie, sa femme legitime doit se coucher
en travers du seuil de la maison, et I’on passe le cercueil par dessus son corps
pendant qu’elle pousse des cris lamentables. Les mouvements des porteurs
sont commandes et regies par un homme qui precede le cercueil en mar-
chant a reculons. 11 frappe, sur un petit gong de metal appele cdi thanh la,
ou sur un morceau de bois dur nomme cap sank, un nombre de coups
determines pour prescrire'' de soulever, abaisser, avancer, reculgr, etc. Tout
ces ordres muets sont ponctuellement executes par les porteurs; le chef des
porteurs se nomme chap him flit (1)-

Pendimt ces preliminaires les musiciens du cortege ne cessent de jouer des
airs funebres; quand le cercueil est pose sur le catafalque et que, tout le
monde ayant pris place, le cortege s’ebranle, les lamentations commencent
dans toute la foule des [larents et des amis, bruyantes, chevrotantes, inter-
minables.

La marche est ouverle par deux porteurs de boucliers ; ces boucliers sont
surmontes d’une tete grimapante et figurent, au centre, le caractere chinois
Imc yfj qui veut dire force; les deux herauts se tiennent de chaque cote de la
chaussee. Le milieu est reserve a I’ordonnateur general ou maitredes ceremonies,
responsable aupres de I’agence de la bonne marche du cortege; il tient, dans
ses mains, un simple baton dont il se sert a I’occasion pour ecarter la foule
indiscrete (pi. 1).

Puis vient le the ki ^), bande transversale d’etoffe blanche dont cha-
que extremite est fixee a une hampe, et sur laquelle on lit generalement
Vong-bach-van Q ^), c''est-a-dire, niiages blancs de I’espoir ; gracieuse
figure qui equivaut a un souhait de bonheur celeste pour Tame du mort;
ou bien encore : tir dmc diro’ng hiru KM fl les quatre eminentes

vertus sont dteintes. Au-dessous pendent deux lanternes de papier; sur Pune
est ecrit en caracteres bleus le nom du defunt, sur I’aulre son age. Apres
I’enterrement, les lanternes sont rapportees a la maison oil on les suspend
aupres de I’autel de la famille.

Immediatement apres (pi. 2) vient le minh-tinh ^ (2) porte par

quatre hommes; c’est un assemblage de bambous d’une certaine hauteur, de
la forme d’un etroit panneau. Il est, suivant la fortune des gens, reconvert de
soie parfois richement brodee ou simplement de papier; I’emploi du coton

(1) C’est-a-dire : celui qui lient le signal.

(2) Minh-tinh signifie nom et prenom,', 'ocr', 'review', false),
(97, '68', 'https://archive.org/download/lerituelfunerair00dumo/page/n97.jpg', '68

REVUE INDO-CHINOISE

est interdit pour le minh-tinh. En haul et en bas sont menages deux petits
panneaux sur lesquels sont peints des tableaux allegoriques, generalement deux
des quatre animaux symboliques (tir-linh (i), ou bien la tortue en-

touree du serpent, qui est, nous I’avons vu plus haul, I’embleme du Guerrier
noir, Quelquefois aussi on remplace le motif du panneau inferieur par le
swastika (2).

L’inscription du minh-tinh doit indiquer Fetat civil du mort, c’est-a-dire son
nom, celui de son village natal, son age et son rang, et ces caracteres sont com-
bines en nombre de telle sorte que, tout en les comptant, si Fon repete menta-
lement la formule suivante : Qui-coc tien-sinh (3), le caractere

tien de cette formule doit tomber sur le dernier caractere de Finscription
si le defunt est un homme. S''il s’agit d’une femme, c’est le caractere sink
qui doit correspondre avec le dernier de la phrase.

Les deux premiers et les deux derniers caracteres de Finscription sont peints
en jaune et tons les autres en blanc. Quand le cercueil est descendu dans la

(1) Les quatre animaux symboliques ou plus exactement, surnaturels, sont le Dragon, la
Tortue, le Phenix et la Licorne.

(2) Le Swastika ou Croix gammee est le signe que portent, sur la poitrine, les statues
du Bouddha.

11 represente un appareil en bois, qui daterait de I’origine des temps vediques et dont le
role, dans le culte du feu, etait des plus considerables.

Fixe par ses quatre extremites au moyen de clous de bronze, on faisait rapidement tourner,
dans une cavite menagee au centre, I’extremite conique d’un bMon, et on okenait ainsi le feu
sacre.

Le nom vedique de ce baton etait pramantha et il est tout a fait vraisemblable qu’il ait pu,
ainsi que le dit Adalbert Kulm, donner naissance a la fable de Promelhee derobant le feu du ciel.
Mais ce qui Test moins, c’est le rapprochement suivant que le savant mythologue opere au
moyen de I’etymologie, entre le mythe du feu et la naissance du Christ : « celui qui fabriquait le
Swastika etait en quelque sorte le pere du feu sacre ; on le nommait Tvastri (devin le charpen-
tier) ; le feu (en sanserif agni) etait I’enfant dieu, ou le fils du dieu (soleil), (les latins en
auraient fait agnus dei) ; les pretres vediques, lui donnant une forme corporelle, repandaient
sur sa tete le soma et oignaient son corps de beurre. Apres cette em’emonie, on le nommait
AKTA : oint (en grec Christos) ; eiifin sa mere, comme plus tard celle de Sakyamouni, s’appelait
Maya ». — (Cfr. Adalbert Kulm. Die Herabkunft des Feuers und des Getlertranks). Voy.
aussi E. Burnouf. — La science des religions, chap, unite des rites).

Le Swastika se repandit d’abord comme embleme vedique chez les adorateurs du feu et du
soleil, dont les derniers de nos jours sont les Guebres et les Parsis ; puis, chez ceux dont la
religion n’etait qu’une adaptation mythique du culte du feu, comme les Grecs et, a leur imita-
tation, les Bomains. — Sclilieinaun a trouve le Swastika sur des objets de bronze et de terre
cuite a Bios et a Mycenes. Les vestales romaines, pretresses du feu, portaient suspendu a leur
collier un ornement de la forme du Swastika. Enfm on a rencontre cet embleme dans les pays
la plus divers ; il existe chez les races teutoniques comme attribut de Thor ; chez les Lapons,
les Suedois, les Danois, les Bretons, dans I’Amerique pre-colombienne, etc. — Les Annamites
en font la marque speciale des statues d’origine indoue, il I’appellent ctw van, c’est-a-dire :
caractere dix mille ; il a en etfet cette valeur dans la numeration chinoise. Le bouddhisme
esoterique a pris le Swastika comme symbole.

(3) Tien-sinh est un appellatif de respect, comme monsieur. Qui-coc est le nom d’un cMebre
philosophe ascete du IVe siecle avant notre ere. Les Taoistes en ont fait un de leurs patriarches.', 'ocr', 'review', false),
(98, '69', 'https://archive.org/download/lerituelfunerair00dumo/page/n98.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

69

fosse, on le recouvre du minh-tinh et on jette la terre par dessus. Les minh-
tinh de papier sont parfois incineres et la cendre jetee sur le cercueil.

Le troisieme groupe (pi. 3) comprend une reduction de maison en bambous
et papier de couleur, qu’on appelle la maison de V esprit (nhd minh khi) ; elle
est destinee a servir de lieu de repos a I’esprit du mort pendant les funerailles,
aussi, est-elle abondamment pourvue de tout ce qui, pendant la vie du defunt, a
pu lui procurer du plaisir ou de la distraction : somptueux mobilier, musiciens,
danseuses, domestiques, filles de joie, invites de distinction; le tout en
papier et, naturellement, de modele tres reduit. Aux angles exterieurs de la
toiture de ce pavilion sont suspendus les attributs de la musique et de la poesie.
La maison de I’esprit est precedee d’un autel portatif surcharge d’oflrandes, de
fleurs et de gateaux. On brule la maison de 1’ esprit sur le bord de la fosse.

La planche 4 de nos gravures represente d’abord un grand panneau d’etoffe
brodee, monte sur un cadre et porte par deux hommes qu’on appelle bide
trw&ng ; deux lettres lisentles vers composes a la memoire du mort, I’un d’eux
les copie. On lit au milieu ces mots ecrits en gros caracteres : « ilfa pensee ne
Voubliera pas »; et de chaque cote : « Son dme est descendue pour toujours
dans les Mnebres et nous ne verrons plus ses levres nous sourire. »

Un domestiqne de la maison offre des chiques de betel aux dames du cortege,
puis apparait une table chargee de victuailles, recouverte et protegee par un
cadre tendu de soie fine ; on y voit un cochon cuit et decoupe, un canard et
un coq, egalement cuits.

D’autres groupes suivent : on voit (pi. 5) une table supportant un vase de
fleurs etune peinture montee en ecran et figurant un paysage; deux amis se
tiennent par la main suivis par leur domestique, lequel porte, autour de son
cou, le vetement blanc qu’en signe de deuil ils vont revetir au cimetiere
lors des dernieres ceremonies.

Un second ordonnateur (pi. 6) precede une table dile edi ban doe ou sont
disposes, sur des coupes, cinq pains de riz glutineux (nep) teints de cinq
couleurs differentes. C’est I’offrande des cinq couleurs qui personnifient la
gamme chromatique de tous les objets naturels que nous pouvons voir; puis
vient un autre bare trip&ng.

La 6« planche nous montre un groupe de masques allegoriques, compose
d’elements heteroclites dont la presence, dans un cortege de funerailles, parait
au moins etrange. Cette coutume vient de la Chine; chacun des masques est
une allusion a une croyance ou a un fait religieux, et la encore chacune des
trois doctrines fournit son element. 11 est inutile d’ajouter qu’au Tonkin, tout
au moins, aucun indigene religieux ou laique n’est en etat de donner une
interpretation rationnelle de ces personnages allegoriques, auxquels ils ont
adjoint des comparses qui n’ont rien de religieux. Quoiqu’il en soit nous avons
constate la presence des masques dans une foule de ceremonies religieuses
ou profanes, qu’il s’agisse de rejouissances ou de deuil, d’un caractere public', 'ocr', 'review', false),
(99, '70', 'https://archive.org/download/lerituelfunerair00dumo/page/n99.jpg', '70

REVUK INDO-CHINOISE

ou prive. Le groupe (i), conduit par deux musiciens, un tambour et un balteur
de gong, se compose ici de huit personnages :

1“ Un personnage dont la tete esl recouverte d’un masque griraaganl
de vieille femme; on I’appelle bii Ido (la vieille), il tienl un drapeau.

2" Une prostituee (con dt) vetue du chapeau de latanier, de la tuniquea
pans noues en ceinture et de la jupe courte des femmes de la campagnc; elle
porte un petit paquet sur I’epaule (2).

Le bodhisattva Uia-tang (3) avec le costume de bonze dont on le revet
toujours au Tonkin. II est coiffe de la couronne de I’officiant et porte a la
main la crosse bouddhique. Dans le Bouddhisme tonkinois, c’est Dia-tang qui
est charge de conduire les ames devant les tribunaux de I’enfer, sa presence ici
s’explique ainsi par ce fait; mais on le rencontre de meme, entoure de ses
bizarres compagnons, dans des ceremonies entierement differentes de celles-ci.

4° Pres du bodhisattva se lient un personnage a tete de cochon avec Icquel
il parait etre en conversation, c’esl son domeslique disent les Annamites etils
I’appellent Bat-giai (4).

5° Un mandarin civil coifle du bonnet a antennes et vetu de la robe a ailes
de ci gales.

6° et 7° Deux mandarins rnilitaires, vetus a I’antique, avec le masque a
figure de tigre, et une panoplie de petits drapeaux fixee dans le dos de leur
tunique. L’un lient a la main une hache, I’autre une epee.

8° Un tigre ; ce tigre fait la joie des enfants qui suivent le cortege, ils le
harcelent, lui tirent la queue, s’ingenient a en I raver sa marche, a lui lancer
d’inolfensifs projectiles, tandis que lui, grimacant et bondissant, les poursuit et
feint de les devorer.

Le tigre est la personnification de I’espril du mal; il symbolise la leniation,
les mauvais instincts, les ennemis du Bouddhisme. Tout ce qui est impur,
pervers, vil, apparlienl au tigre dont le dragon est I’antithese. Les deux ani-
maux representent I’antagonisme des forces opposees, dans le monde physique
comme dans le domaine de Uabstraction. Les puissances occulles, sorciers,
devins, magiciens, reconnaissent le tigre comme leur maitre et son image,

(1) On I’appelle en annaniite : pliu-d-ng cheo dong dwb-ng.

(2) L’artiste a nublie, dans son dessin, le compagnon oblige de la con di, c’est le thcing ngo,
personnage figurant un Chinois et qui, un parapluie ala main, manifeste a tout propos le plus
tendre empressement autour de sa compagne. II n’est pas de con dl sans thang ngo.

(3) Dia tang bo tat Ai 1^. En Cbine, c’est Muc lien qu’on represente, et il esl la

pour rappeler la legende de sa descenle aux eni''ers a la recherche de sa mere. (Voy. de Groot.
Les fetes annuelles d Emoui; la legende de M.Xudgalv.xyana. p. 416 et suiv.).

(4) Bat gioi A est manifestement un diable a tele de cochon et sa presence aupres
du bodhisattva, qu’il semble guider, ou tout au nioins acconipagner, semble indiquer qu’il
s’agit bien ici comme en Chine de I’allusion a la legende de Maudgalyayana, et que les Anna-
mites, dans leur ignorance, onl substitue Bja tang a Muc lien.', 'ocr', 'review', false),
(100, '71', 'https://archive.org/download/lerituelfunerair00dumo/page/n100.jpg', 'RITUEL FUNERAIRB DES ANNAMITES

71

seule, trone dans leurs sanctuaires. Comme roi du mal il domine tons les
fantomes et les mauvais esprils, sa seule presence les reduit au respect et
neutralise ainsi leur malfaisante initiative. Sa presence ici s’explique done
naturellement.

En arrivant au cimetiere, les mandarins militaires livrent au tigre un simu-
lacre de combat autour de la fosse afm d’eloigner les diables.

En arriere du groupe de masques s’avancent quatre porteurs d’eloges
funebres, offerts par des amis ; ces phrases, qui vont presque toujours par
deux, d’ou leur nom de cdu doi (phrases doubles), ont la meme signification
que nos couronnes mortuaires ; le nom du pieux donateur est ecrit entre les
deux vers du distique, avec une formule de respectueuse dedicace. Le des-
sinateur scrupuleux tient a nous faire savoir que Tune est otferte par « les
fournisseurs du defuiit, proprietaires de la maison du large profit » (quang-
loi), I’autre par les « amis de son fils et la troisieme par « ses secretaires
Tan et Tim y>.

On lit sur une des sentences :

(( La peinture pent rappeler ses traits, mais non nous rendre son visage. —
Des diamants peuvent former un tresor, mais non nous rendre son dme. »

Une table (pi. 7), portee a I’epaule, est recouverte d’objet divers ; on y voit
une lampe avec un retlecteur compose d’un disque metallique de diflerentes
coiileurs que Fon appelle bach dang (lampe centuplee) ; une pendule europeenne
qui jure quelque pen au milieu de ces symboles etranges mais qui, neanmoins,
constitue ici une note bien tonkinoise, en ce qu’on la retrouve dans les endroits
en apparence les plus inaccessibles a Fintluence occidentale. Un groupe de trois
statuettes que Fon appelle les tarn da ^ ou les trois abondances; Fune
tient un enfant dans ses bras, e’est le bonheur domestique ; la seconde tient un
sceptre precieux^ e’est la fortune ; la troisieme tient une fleur de lotus, elle
personnifie la longevite et la bonne mort.

Les planches suivantes continuent la serie des porteurs de bannieres lauda-
tives ; on voit de riches particuliers suivre le cortege accompagnes de domesti-
ques portant Feventail, la pipe a eau et la boite a betel de leur maitre. Au
milieu (pi. 10) apparait Folfrande dite des « cinq fruits » : la pomme cannelle,
la pasteque, la grenade, le citron dit « main de bouddha » et Forange ; puis,
protegee par un leger grillage, une reduction de montagne en rocaille (pi. 12),
avec des pagodes en terre cuite et des arbres minuscules.

Le vase a trois pieds, soutenant un enorme morceau de bois d''aigle sur
lequel est ecrit aparfam celeste », est place sur un autel portatif (pi. 14), entre
deux flambeaux tigurant des personnages montes sur des tortues. On a seme, sur
le chemin, des lingots d’or et d’argent en papier; ce sont des offrandes aux
esprits du sol, des chemins, des carrefours, auxames erranteset abandonnees,
qui n’ont laisse personne sur la terre pour entretenir leur cuite.', 'ocr', 'review', false),
(101, '72', 'https://archive.org/download/lerituelfunerair00dumo/page/n101.jpg', '72

REVUE INDO-CHINOISE

Le defile des bannieres funeraires se termine par Fautel du lion de fruits
(pi. 16). Cette piece, que Ton a coutume d’offrir aussi en cadeau le jour de Fan,
est entierement composee de fleurs et de fruits; sa robe jaune est figuree avec
des oranges^ ses oreilles en forme de comes (car il tient du dragon) sont des
citrons digites, ses yeux rouges sont obtenus avec des cakis, et ce sont les
panaches qu’on voit sous les regimes d’arequiers qui forment sa queue et sa
criniere.

Le groupe religieux est represente par les planches 17 et 18. Le bateau Bat
nha, en forme de dragon, monte par huit esprits de Fair (kim cu''O’ng), doit con-
duire Fame au mont Merou. Les bonzesses et les femmes pieuses de la localite>
chacune tenant a la main une petite banniere bouddhique (pbrnan), sur laquelle
sont ecrites en chinois des dharanis, portent sur leur tete le font de soie.
C’est une longue piece d’etoffe brodee de fleurs et de nuages, qui figure le
pont sur lequel doivent passer les ames en quittant cette vie ; Fetoffe, tendue
horizontalement, est attachee d’une part au bateau Bat nha, et de Fautre a la
petite pagode qui suit le groupe; elle repose sur la tete des bonzesses. Les
offrandes de la petite pagode consistent en fruits et en une sorte de gateau de
riz glutineux qu’on appelle oan.

Tout cortege de cette importance comprend un buffet ambulant (pi. 18), ou
les assistants peuvent s’abreuver de the et d’eau fraiche, et renouveler leur
chique de betel.

La planche 19 figure le cdi phwo-ng du ; c’est une sorte de dais d’etofife
blanche, aux quatre angles duquel sont suspendues des corbeilles de fleurs,
presquetoujours artificielles et de fabrication chinoise, et sous lequel se tiennent
les notables et les personnages de distinction en habits de ceremonie. Les
groupes de comparses qui suivent portent des emblemes ou des accessoires
allegoriques. Les cdu doi khung, c’est-a-dire les distiques funebres, ont change
de forme; chaque vers est peint ou brode sur un long et etroit panneau
d’etolTe, fixe a une hampe (pi. 20). Les lanternes carrees {dm song dang)
sont disposees par paires au sommet d’un long manche (fig. 21). On voit en
outre une grosse lanterne en forme d’amande sur laquelle est ecrit Fage du
defunt (pi. 22); deux eventails d’apparat tres ornementes; huit lanternes
figurant les huit objets precieux {bat bmi), c’est-a-dire les deux flutes accouplees,
la guitare et le khanh, qui representent la musique ; la corbeille de fleurs qui
symbolise les dons de la nature ; Feventail qui est le vent leger qui tempere
les ardeurs du soleil d’ete; le livre, source de tout savoir et de toute sagesse;
les tablettes litteraires qui regoivent et fixent les pensees fugitives, les subtiles
conceptions de Fesprit, et la calebasse qui represente, en Asie orientate, notre
come d’abondance.

Avec les planches 24, 25 et 26, le defile des emblemes continue, ce sont :
deux panneaux a distique, en forme de pasleque et deux autres en forme de
feuille de bananier; huit lanternes en forme de fruits symboliques, la grenade,', 'ocr', 'review', false),
(102, '73', 'https://archive.org/download/lerituelfunerair00dumo/page/n102.jpg', 'RITtlEL PUNERAIRE DES ANNAMITES

73

embleme de la fecondite ; I’amande, embleme de la longevite, etc. Puis ce sont
les femmes qui interviennent (pi. 27), elles sont precedees d’un maitre des
ceremonies qui, arme de sa baguette, ouvre la marche, suivi lui-meme par
deux porleurs de lotus et quatre porteurs de panneaux a distique. Sur le plus
grand de ces panneaux, on lit que le defunt fut assez lieiireux pour contempler
ses enfants de la quatrieme generation.

Les deux premieres femmes du groupe (pi. 28) tiennent a la main des
panneaux transparents {cdi bien) sur lesquels sont ecrits, pour I’enterrement
d’un homme: fidelite, merite, el pour celui d’une femme: purete, soumission.
Puis defilenl huit femmes portant des appareils de suspension ornes de papiers
de couleur et de glands de soie, sur lesquels on depose des fleurs; chacune des
femmes tient un eventail a la main.

lie deuxieme groupe feminin (pi. 29) se compose de deux porteuses de ban-
nieres (t/idt tudn), sur lesquelles sont encore brodees (s’il y a lieu) des allusions
an grand age du defunt, et de six porteuses de lanternes chinoises a verres de
couleur. Dans le troisieme groupe de femmes (pi. 30), on remarque deux
lanternes carrees dites mieng Het; deux grands eventails d’apparat, en plumes;
deux femmes portant dans de riches boites les bijoux du mort; deux porteuses
de phat Iran ou chasse-mouches en crin de cheval, et deux porteuses d’encen-
soirs {hwffng Iw). Ces encensoirs sont en cuivre, on les suspend a I''extremite
d’un gdnh; un sac de copeaux odorants, ou de toute autre substance destinee a
alimenter I’encensoir sert de contrepoids a I’autre extremite. Les chapeaux
des porteuses d’encensoir sont de forme etrange et garnis lout autour d’une
sorte de bavolet, on les appelle non cd gdnh; c’est une reminiscence des cha-
peaux des femmes hak-ka, qui les portent encore ainsi aujourd’hui dans la
province de Canton.

Le char de I’dme s’avance ensuite. II est porte par des femmes et precede
d’un groupe de musiciens qui joue des airs joyeux afin d’empecher I’ame de
tomher dans la tristesse; I’orchestre se compose de huit instruments (pi. 31).

1° Le cdi sinh lien : instrument compose de sapeques de cuivre enfilees
dans des chevilles sur deux morceaux de bois que Ton frappe I’un centre
I’autre, ou que I’on fail vibrer en les frottant au moyen d’un archet de bois
dont la tranche estgarnie de crans ; on joue du sinh tien en esquissant un pas
de danse avec lepied.

2o Le cdi dan nguyet : guiiare a deux cordes en forme de lune, d’ou son
nom annamite.

3° Le cdi dan ti *. guiiare oblongue a quatre cordes.

4° Le cdi cdnh : petit tympan de cuivre, fixe par des Cicelies au milieu
d’un cercle metallique pourvu d’un manche.

5° Le cdi ong dich : flute de bambou.

6® Le cdi dan tarn : guitare a trois cordes dont la caisse. Ires petite, est
recouverte de peau de serpent ou d’iguane.', 'ocr', 'review', false),
(103, '74', 'https://archive.org/download/lerituelfunerair00dumo/page/n103.jpg', '74

REVUE INDO-CHINOISE

7“ Le cdi trbng giang : petit tambourin.

8® Le cdi 7ihi : violon a deux cordes entre lesquelles Tarchet est enche-
vetre de maniere a produire le son dessus et dessous.

Le char de I’drrie renferme I’ame du defunt, figuree par la piece de soie
blanche que I’on a posee sur la poilrine du moribond pour recevoir son dernier
soupir ; elle a ete repliee et nouee d’une certaine maniere, elle repose sur la
tablette du mort. Cette tablette, qui se dresse sur un petit trone dore et laque,
presente un etroit panneau sur lequel une ligne d’ecriture verticale donne le
nom du mort, et une autre ligne, a gauche de la premiere, le nom de son tils
aine.

Des cierges allumes, en cire vegetale (1), des offrandes de the et de lleurs,
des chiques de betel et un petit crachoir sont disposes devant Tame en soie.

Sous I’autel se tiennent deux femmes ; elles portent les dernieres chaussures
du mort, et la pile de coussins {cdi goi) sur laquelle il avait coutume de se
reposer. Une nourrice allaite le dernier-ne masculin de la famille, lequel est
coitfe de la couronne de deuil.Laplusjeune fdleou petite fille du defunt marche
sous le char de Tame, conduite par un domestique en deuil ; elle est elle-meme
revetue du grossier costume de deuil en fibres de chanvre grossier.

Le char de Fame est suivi du groupe des le sink (pi. 33) ; ce sont des lettres
vetus de deuil, c’est-a-dire d’une robe blanche a longues manches, d’un turban
et d’un pantalon blancs ; leurs cheveux sont denoues et leur retombent sur
les epaules, ils tiennent chacun un flambeau allume.

Le groupe des tambours et des musettes funebres (pi. 34) precMe immedia-
tement le catafalque ; les tambours marquent un temps de marche tres rythme,
les musettes modulent, avec force tremolos, une phrase lente et triste comme
une plainte, toujours la meme.

-f-

>

:>

Ifm

:> :

7#1

> >

—

r" —

n -

! !

1

1

r

m M

1/ 1

A

A

A

A

L

it

1

L

''Ll

ri

vV}

i ..

M ..M.

\

■ W

s

W ^ W w

\

> > > >

Le catafalque {cdi dai die) represente sur la planche 34 est d’une grande
richesse, en harmonie avec le reste du cortege. G’est un vaste assemblage de
bambous reconvert de papier et representant une maison a plusieurs etages ;
il est porte a I’epaule par seize hommes ; sur les cotes marchent deux hommes

(1) Le Bouddliisme defendant le nieurlre des aniniaux, on ne saurail, en principe, se servir
d’une maliere eclairante d’origine animale.', 'ocr', 'review', false),
(104, '75', 'https://archive.org/download/lerituelfunerair00dumo/page/n104.jpg', 'KITUEL FUNERAIRE DES ANNAMITES

75

porteurs de longues fourches {cdi nang), ils sont charges d’ecarter les branches
d’arhres qui pourraient gener le passage de I’encombrante machine. Deux autres
portent de longs ecrans sur lesquel e.^t peint un caractere qui se prononce « a »
et qui n’a aucune signification, en ce sens qu’il n’est jamais employe seul ; il est
a remarquer que le milieu de ce caractere forme une croix.

Le cercueil repose sur le plancher du catafalque, il est recouvert d’une etoffe
de sole jaune ; sur la partie superieure sont disposes les objets suivants : un
oeuf cuit, un bol de riz cuit et sept flambeaux allumes, disposes de maniere
a tigurer la constellation de I’Ourse du Nord (bac dao). On a reuni, aulourdu
cercueil, tout ce que Ton a pu trouver dans la famille d’objets rares ou
precieux.

Sous le catafalque, vetues de grand deuil, marchent les filles et les brus du
defunt ; le vetement de grand deuil se compose d’une tunique en fibres grossieres
de chanvre, ou mieux encore en fibres de bananier, sans coutures ni ourlets, et
qui ressemble a un vetement d’herbes, d’une robe et d’un pantalon en coton
blanc dont les fils, les filles et les brus doivent decoudre les ourlets pour le
deuil d’un pere ou d’un beau pere (ils peuvent s’en dispenser pour le deuil
d’une mere ou belle-mere). Les cheveux sont denoues etflottent dans le dos, le
front est ceint d’une couronnede corde grossiere.

Quand le fils aine conduit le deuil de son pere, il doit marcher a reculons
devant le catafalque^ jusqu’au cimetiere. An retour il marche devant le char de
fame. Derriere le catafalque s’avancent les Ills du defunt; ils suivent le cer-
cueil, le corps courbe et appuye sur un bMon en bambou, dont la moitie supe-
rieure est ronde en memoire du Giel qui est rond, et la partie inferieure carree
en memoire de la Terre qui est carree. Pour les femmes on prend des batons en
bois de « vong », leur longueur est determinee, ils doivent atteindre la hauteur
du ccBur.

Les gendres viennent ensuite portant sur la tete le mu cdu, sorte de
couronne de coton retenue sous le menton par une corde plus petite ; le reste
de la famille se tient sous un dais de coton blanc ferme sur trois cotes ; la
prennent place les petites fdles, soeurs, nieces et parentes eloignees, il’exclusion
des hommes. Ce dais {pimo-ng du) ferme le cortege.

Quand le trajet de la maison mortuaire au lieu de la sepulture est de quelque
duree, le cortege fait une halte a mi-chemin. Onadresse pour cette circonstance
un abri pour la famille et un autel devant lequel on de|)Ose le catafalque. On
precede alors a une ceremonie dite Trung do, qui consiste a chanter des
versets et a offrir des libations et des presents de papiers votifs aux esprits du
cbemin pour se les rendre favorables jusqu’au bout.

Les aliments out ete a I’avance disposes sur des tables, et ceux des assistants
dont la demeure est loin et qui ne peuvent suivre les funerailles jusqu’au bout,
se restaurent et quittent, a cet endroit, le convoi mortuaire pour rentrer
chez eux.

r', 'ocr', 'review', false),
(105, '76', 'https://archive.org/download/lerituelfunerair00dumo/page/n105.jpg', '76

REVUE INDO-CHINOISE

Yersets qu’on psalmodie pendant le trajet

« La route est humide, quand sechera-t-elle ? Devrons-nous done attendre
jusqu’au matin?

« La mort met un terme a la vie, la vie ne saurait reprendre apres la
mort (1); e’est pourquoi les survivants pleurent sur celui qui les a quittes.

(( G’est pourquoi tous, sans distinction de rang et de savoir, viendront
souvent ajouter de la terre a son tombeau.

c( Les diables sont effrayes de la longueur du chemin, ils excitent les gens
a marcher vite.

« Songez que I’homme est forme d’un souffle.

(( Pendant la vie le souffle anime le corps, apres la mort le souffle s’envole
et le corps inerte demeure sur la terre.

« Le corps inerte est garde par les esprits; le souffle est parti mais les esprits
restent dans les os, qu’ils en sortent !

(( LMme s’est fixee a I’Est ou a I’Ouest, ou au Nord, ou au Sud, ou au Giel,
ou dans la terre.

« Qu’elle revienne ici et qu’elle rentre dans le cadavre ou elle demeurera en
paix pendant dix-mille generations.

(( Sur la montagne de Ngoc-Ban se trouvent neuf dragons qui soufflent de
I’eau dans I’obscurite profonde.

(( L’ame va s’y rendre pour se laver de ses impuretes, et afm que les osdu
cadavre deviennent blancs.

(( Puis, montee sur un nuage et abritee par des vapeurs, elle montera au
Giel, rapide comme la pensee.

« Ouvrez a I’esprit des yeux, afm que I’on voie clairement.

« Ouvrez a I’esprit des oreilles, afm qu’on entende distinctement.

« Ouvrez a I’esprit des narines, afm qu’on per^oive les odeurs.

« Ouvrez a I’esprit du gout, afm qu’on pergoive les saveurs.

« Ouvrez a I’esprit de la langue, afm que I’on enonce nettement ses pensees.

« Ouvrez a I’esprit du coeur, afm que I’on ressente les impressions exterieures.

« Ouvrez a I’esprit de I’intelligence, afm que I’on puisse analyser ses im-
pressions. »

INHUMATION

La fosse a ete creusee a I’avance : elle est orientee d’apres les instructions
donnees par le « dia ly » ou geomancien, dont le role est absolument inde-
pendant de celui du bonze, bien qu’il exerce son office conjointement avec
celui-ci dans les memes circonstances. L’art du geomancien est extremement
oomplexe ; il comprend non-seulement le choix de la sepulture, mais encore

(1) Ce verset est en contradiction avec la croyance a la transmigration qui est la base du
Bouddhisme.', 'ocr', 'review', false),
(106, '77', 'https://archive.org/download/lerituelfunerair00dumo/page/n106.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

77

I’emplacement favorable a I’etablissement d’une maison, d’un temple, etc. ;
I’orientation convenable, non d’apres la direction de la brise on la position du
soleil, mais d’apres des influences occultes dans lesquelles les dragons, les
etoiles, les esprits du sol, la veine magique de la terre, etc., jouent le plus
grand role.

Les accidents naturels ou artificiels du sol, autour de la sepulture, doivent
presenter un ensemble favorable et constituer aupres du mort comme une
sorte de mobilier imaginaire. Plus le geomancien peut decouvrir de presump-
tions d’objets et d’accessoires naturels dans le paysage qu’il a choisi pour la
sepulture, plus celle-ci est favorable, mais il est des objets de toute necessite
sans la presence desquels il n’est pas de sepulture possible : le coussin d’appui
pour tout le monde ; la table, I’encrier et le pinceau, pour les lettres ; le sabre,
le cheval, pour les militaires, etc. Une montagne a Thorizon, un tumulus
dans la plaine, forment un excellent oreiller de sepulture, et on oriente la tete
du mort dans cette direction. Une pierre, un relief du sol, representent faci-
lement une table, vers laquelle on tourne le pied du cercueil ; un arbre aupres
d’un etang ou d’un puits, constituent le pinceau et I’encrier. Il faut de plus
que, dans la configuration generale du sol environnant le geomancien puisse
determiner, dans ses lignes principales, la figure du Dragon a droite de la
sepulture, et celle du Tigre a gauche.

Quand une sepulture se trouve placee dans de bonnes conditions geomantiques,
le bonheur de la famille est assure et tout doit reussir aux enfants du defunt.
Aussi, quand le malheur s’appesantit dans une maison avec une certaine persis-
tance, en recherche-t-on les causes dans la plus ou moins bonne orientation ou
situation de la sepulture des ancetres ; il n’est pas rare de voir, dans ce cas,
les enfants proceder a I’exhumation des restes de leurs parents, afm de les
placer dans une sepulture meilleure determinee par un geomancien plus habile.
Il est, pour cette operation, des cercueils speciaux en terre cuite, sans couver-
cle, longs de 30 a 80 centimetres seulement, et perces de trous sur les cotes et
dans la paroi du fond afm de laisser circuler I’esprit gardien des os.

La meilleure sepulture est celle qui se trouve placee dans la gueule, ou a
proximite d’un organe important du grand Dragon du sol, dont les fleuves et
les ruisseaux sent les arteres et les veines. Une telle sepulture assure la posses-
sion du trone aux descendants du mort.

Toutes les dynasties annamites pretendent avoir regne par I’influence de
I’heureux choix d’une sepulture. Nous nous etendrons, plus loin, davantage
sur ce sujet qui fait partie integrante des pratiques funeraires des Annamites.

La fosse doit comprendre deux parties : la partie superieure qui est disposee
a trois gradins (ba bifc), et la partie inferieure ou fosse proprement dite, qui
s’ouvre au centre de la premiere. La terre est rejetee sur un seul cote ; on y
place le minh-tinh et les ex-votos viennent se grouper autour, pendant que
les presents, les offrandes, les autels portatifs sont disposes et la.', 'ocr', 'review', false),
(107, '78', 'https://archive.org/download/lerituelfunerair00dumo/page/n107.jpg', '78

REVUE INDO-CHl NOISE

Quand le cortege est arrete, et qiie le cercueil est apporte pres de la fosse,
le bonze dit:

Si le miroir est pur il doit refleler la lumiere, la biire pdnetrer partout,
et il n’est pas alors de lenebres qui ne puissent eire dissipees. L’esprit ouvre
les voies, Tame s’ecliappe et le suit ; elle penetre, guidee par sa lumiere,
dans le sejour des ombres ou elle doit preparer sa transmigration. »

Pendant qu’on descend le cercueil dans la fosse, le bonze dit :

(( Transportez le cercueil. Au premier signal, soulevez-le; au deuxierne si-
gnal, deplacez-le avec precaution; au Iroisieme signal, faites-le descendre au
fond de la fosse, d’ou jamais il ne doit remonter. »

Le cercueil ayant touche le fond de la fosse, on en rectifie Porientalion au
moyen de la boussole ; pendant ce temps, la famille elanl rangee sur un des
coles, on depose le minh-linh sur le cercueil, et la famille et les assistants
jettent dessus des boules de terre enveloppees de papier dore. On apporte
ensuite la tablette du mort, laquelle etait placee sur le char de Fame. Le fils
aine prend place au pied de la fosse, ayant autour de lui ses autres freres;
il s’agenouille pour larecevoir, il la prend et I’eleve au-dessus de sa tete, puis
il se releve et la presente au plus lettre de la famille que I’on a, pour cette
ceremonie, designe au prealable et qui est charge d’en completer I’inscription.

Le dernier caractere de cette inscription qui a ete ecrite a I’avance, et qui
est le caractere chu ± (maitre), a ete laisse incomplet a dessein, il lui man-
que line sorte de virgule a la partie superieure ; dans cet etat 3E il signifie
seigneur ou roi. Le parent lettre, d’un coup de pinceau, complete le caractere,
et c’est a ce moment precis que Tame du defunt vient animer la tablette; on
la depose alors sur un autel portatif devant lequel le fils aine va se prosterner.

Le bonze fait lenlement le tour du cercueil, en lui presentant toujours le
cote droit (pradakchina) , sept fois pour un homme, neuf Ibis pour une femme,
et en recitant des dharanis.

Les amulettes suivantes (fig. 61, 02, 63 et 64), peintes sur des planchettes
de bois de fer (go lim), sont placees aux quatre angles de la fosse correspondant
aux points cardinaux, afin de la preserver centre I’invasion des mauvais esprits.

D’apres le Tam-giao, Lao-tu* (Lao-tse) dit ; « ceux qui ne pourront, pour
cause de pauvrete, proteger au moyen de formules ecrites la sepulture de leurs
parents centre les mauvais esprits, devront observer scrupuleusement tous les
preceptes de la piete filiale; cela suffira pour en tenir lieu et ils assureront
aux os de leurs ascendants le calme dans la tombe. »

Les fossoyeurs ou les domestiques de la maison du defunt precedent alors au
corablement de la fosse, et enfouissent le minh-tinh avec le cercueil ; ils elevent
au-dessus un petit tutnulus affectant la forme d’un long rectangle, et placent a
une extremite, du cote des pieds, une petite stele funeraire d’ environ quarante
centimetres de hauteur, sur laquelle on grave seulement le nom du mort et la
dale de son deces.', 'ocr', 'review', false),
(108, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n108.jpg', '. . sraioKiHO-ocmi

■

, vSf-^oi fcl sfy a^q ^loqqg )?.9 lioiio''iao ol ?)n.p is- ,sJ5y''.i . Jes s^si''ioo &I bafioO
. '' '' ■ I . ■ • ^ ; Jit* 8&«od si

Jaojifiq is''iJonyq siifilfir .sSisiinul ci isJoItsT jiob ,u ^^iq 3f;9 -lioihfl al Vi n ■

. onvua Jnqaa'' J ,,89^iaajb pit^-''insaaiiiq sn iiip & idoiisj sb aisis 8«q jas''n ii Js
: > ,''>q*]frujl f58 ^ifiq ssbiij^'' .s^iansq aiis , Jid? - srjo sqqjsibi''a sn;y''I ^asiov asf

■ « .flOflri3iai8f!5Tl Bf ''laiijqs''iq Jiob s!i3 ijo- es''jdnjo''asb lift/ltia yi gm:b

.■ !;, . ’ : Jib a;,''Ood s{ ^a''agbl f,! 8,rj.ab {l$i'' jiao 6i bfiSOEsb ao''tfj) ,?r:j;br;9''f

-18 sfidj^zwab HB-.; ef-ssvoi''fiOH d.fi-''BiS ''isibiS''K //A .tiaaoooo pi .•''ifioqs.nKvT
V: sibnoossb^al-eoiiiA jBeofa Siusialo''fj Wi ;..''ioiii;Bo6'';q osyo ol ssojilqb*)

. '' A . iiob 0 : !• l)o’b inoi

■ nb^/io <9igoi'' cl-sb boobsi Siipsjoj be bourisaa.^ j
i bo!'' ..-A ''103, 56 fjfiB''j infiib-a''iiffi.e''l gi ^gqmai so MBbaaq '' sloei : .

V gJnfijdeas 391 js aliicnfd. g! io ''''.''-euaiuo si -U''s iliiU''ftabo o-a,

V ;bj:ioqqB iiO .s''lob ioiqfiq sn gosqqotavno &T(Sj vai)

I''.lBip, -Sii- >9rni''I 3b ogno sPq''oid Jhdt sbi/q- i'' ifb .oa.

sblJiie 83?;. ^0 ''-sb *;»>:• ,&?5dj .p; ,,b inlL I''.r, 30,

.31^3 sa sb 8b?£StH3b jJVoio i io beSrA . /j: .Vaa.ilo) -ivioo

tro''^r or-D siliap/i fV oa.a.. A.; •■:; •'' j

ooisiq/iioo n ''■■ * " ■• ■

^ ^ Kic:* ''*/

r.a]no?vu''x ’t''oisiqffio.’; na''b
.(SoaxjVr. !■ B- s.ts.'')ob PJ-j
,u?i Ic ;- i3i,a3b B ;o:

Kir" ,S''i.;, ,\5lb,fj3 O; o.irr'' |it;op ,.-''X.-j.,
’ ••ii?

■1*0 -JaL’ li''O jS

ook-

0A‘:0 ei; ■''■’io

..yi n

..1 1:^

[0-;! ,.>''tu - :

> it

i ■'' •''

.. )!.

-e- r''ffJS-; a''v''', 'ocr', 'review', false),
(109, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n109.jpg', '', 'ocr', 'review', false),
(110, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n110.jpg', 'g|natiliqiie', 'ocr', 'review', false),
(111, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n111.jpg', 'l1

■ ''''ii. ■■ .

P''--.

W''-.

‘. >

QX

• gSTiMAWR'' gaia aijusaHr^; jarma -

■■■"''■/'' ■ '' ^^- ■: . • -

w^BO•^ Aj aa TJMionAQ sr/iToa xua aaaAJ^ a gsT-ragtowA

. -•? ■-•

^ ‘T.

■«! - .r- ^

^ '' • rv. ,>v v;*. ■•

iiys

I w.-

:'' {:■:-¥ -A

A-^. -■- ■• S;‘, . »!’-(, r • ; ; -t#’^ ''■■ •''< !''■''■

• ’ , ’•»'' ''. '' ^ •''••* ■ ..“’v ''* ''

Vi..: p‘:*-:^ ‘v-rAi^cU c:iT'';''ifepa''5<I i''yhwA^

■ . b b, // ■;x''«

■ '' . - 6 :i •: r *Cs

.”:v'':a. £v ;i^'' ■»’ ■

!7;y? ;''.-r‘i^^5y V''

.'' I . ■. ''. ■ ■'' '' ■ .''

:i'' . ''; ■ ■ '' >

i:. -ij- •''"/■'' ''. ■■ •>;; i^;V/v:

0^''-'' S'' ,

■"^ ■ifv

K*

Vi ''• / -V - ^ \4 '' ’ ■• • » i.

■ ■ .V- :.; ..

S '' >■:.■’ .■S''.v. '' -vr

.'' '' 1 '' ^ -^iS'' ■“ ■• T ■ . .• ^ ^,^. ..

• , s?.''. ■^'' ■• • ■ ••“- " ■ '' ’ J-'' i- .•

It

■'' .;''AV''^''

s;ife

fSi

., ''■■''■‘v- , -/O''

V ••

-'';r^

■‘■. -a Vv

■ ‘ • .. ■ cV^ /', 'ocr', 'review', false),
(112, '79', 'https://archive.org/download/lerituelfunerair00dumo/page/n112.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

79

Pendant que I’on forme le tumulus sur le lombeau le bonze dit:

(( Voici que la tombe est fermee, le monticule s’eleve, de chaque cote deux
gardiens fideles veillent ; le Tigre et le Dragon. En avant, la montagne se dresse
comme une table d’autel. Le monde des vivants sur la terre et le monde des om-
bres dans les enfers sont differents, comme sont differenles aussi les bonnes et
les mauvaises actions. Dirigeons notre esprit vers le droit sentier de la raison
et de la vertu ; qu’il nous soit permis d’ajouter a ce monticule quelques grains
de sable jaune. »

II prend de la terre et la jette sur le tumulus^ puis il reprend :

(( Le Ciel s’incllne vers le Nord-Ouest, la Terre s’incline vers le Sud-Est,
le solitaire a mis du sable a I’endroit ou il en manquait, sur le monticule
funeraire. Ainsi complete, il subsistera pendant mille ans, indestructible comme
la montagne. — Cap cap sa ba ha. »

Le personnel religieux qui a accompagne I’enterrement, bonzes, acolytes et
bonzesses, fait trois fois le pradakchina autour du tombeau en chantant :

« Dites souvent la priere de Bat-nha, vous chasserez la crainte de votre coeur
et vous traverserez facilement la mer de misere. »

« Dites souvent la priere deBat-nha, vous eviterez tous les malheurs du monde
et vous obtiendrez la sagesse. »

« Dites souvent la priere de Bat-nha, vous comprendrez la puissance des
Genies et vous attirerez sur le roi le bonheur et la longevite, »', 'ocr', 'review', false),
(113, '80', 'https://archive.org/download/lerituelfunerair00dumo/page/n113.jpg', '80

REVUE INDO-CHINOISE

L’^difice de papier dont on avail reconvert le cercueil, ainsi qu’iid certain
nombre d’objets en papier representant des meubles, des objets qu’affeclionnait
particulierement le mort pendant sa vie, ainsi que des chevaux, des bateaux,
des figures de femmes et d’enfants sont brules sur sa tombe.

CEREMONIE A LAQUELLE DOIT PROCEDER LE FILS aInE POUR EVITER QUE LES
RESTES DE SON PERE NE SOIENT DEVORES PAR LE CELESTE TIGRE BLANC

{Les jours favorables pour cette ceremonie, a part le jour des funerailles,
sont : le fer jour du fer mots, le 4® jour du j2e mois, le 6® jour du 3^ mois, le
8^ jour du 4e mois, et ainsi de suite jusqu''d la fin de Vannee, en reeulant de
deux jours d chaque mois.

PRIERE

« Quand I’homme vient a naitre et que ses organes s’ouvrent a fair exte-
rieur, ils ne contiennent encore aucun bon principe; seuls les elements dm
et dwrrng, opposes et contraires, luttent enlre eux, chacun pour la possession
entiere et exclusive du corps et de fame.

(( Quand la vertu triomphe, quand les bons sentiments femporlent, c’est
grace a f influence du Ciel.

« Je m’appelle X..., mon pere est mort depuis moins (ou plus) de dix
jours ; on procede aujourd’hui (ou bien on a procede) a ses funerailles et je
desire proteger son cadavre contre la ferocite du Tigre blanc; je me prosterne
devant le tombeau, et je depose sur le tertre des presents pour le Genie du
sol. Je me prosterne de nouveau et je presente au Tigre blanc le sang d’un
coq immole a son intention, en le priant de venir le boire. »

On pent aussi presenter un coq entier ; dans ce cas, le coq est cense etre
substitue au cadavre meme du defunt, et il faut dire :

(( Je presente avec respect le corps d’un coq avec son sang, priant le Tigre
celeste de le manger a la place du corps du dMunt, afm que celui-ci reste en
son entier dans la sepulture qui le conservera. L’ame et le corps doivent
se garder intacts, afm d’assurer le bonheur aux posterites successives. L’ame
ne peut transmigrer si le corps est divise et disperse^ et le bonheur ne pent
descendre du Giel sur des posterites dont les ancetres ont ete devores dans
leur tombeau par le celeste Tigre blanc. »

Apres avoir recite cette priere, on enlerre le coq aupres du tombeau, non
sans avoir au prealable inlroduit dans son corps une amulette dite des neuf
dragons, en disant :', 'ocr', 'review', false),
(114, '81', 'https://archive.org/download/lerituelfunerair00dumo/page/n114.jpg', 'RITUEL FUNERAIRB DES ANNAMITES

81

« Le Ciel est rond, la Terre est carree; il y a six moyens (1) el dix pr^ceptes (2) ;
que cent fantomes se cachent, que les demons s’enfuient, que mille diables
soient extermines et que tous les autres soient chassfe a plus de mille li,
jusqu’au del^ des forets, jusqu’au dela des mers, avec la rapidite de la pensee. »

Les obseques sont terminees; on eleve une table devant la tombe et on y
depose des aliments, c’est ce que Ton appelle le rite thanb phan : puis

chacun se retire, Tame en soie est rapportee a la maison et placee devant la
tablette sur Tautel. Apres cent jours on I’enterrera sous I’autel domestiquc.

All retour des funerailles la famille fait, dans la maison mortuaire, des
sacrifices purificatoires ; a cet effet, on seme du sel et du riz sur le pave de la
cour, sur le seuil de la maison et a I’endroit meme ou est mort le defunt, en
disant :

«: Que tous les rnauvais esprits qui hantent cette maison s’enfuient et se
dispersent, et que les enfants puissent en paix vivre ici de longues annees. »

(1) Les six moyens de passer sur I’ autre rive, c’est-a-dire d’arriver au Nirvana ^

^ (luc do dao bl ngan). Le texte donne : Lu-u Ba la mat, ce dernier mot est la trans-
cription chinoise du Sanscrit Paramita, qui a le meme sens.

Ce sont :

lo La charite (Dana) ;

2° La moralite (S’iLA) ;

3o La patience (Kchanti) ;

4o L’energie dans les pratigues religieuses (Virya) ;

5° La contemplation (Dhyana) ;

6o La sagesse (Pradjna).

Pour passer a V autre rive, il faut traverser I’ocean de la naissance et de la mort, c’est-a-dire le
sink tic- dai hai ; c’est I’existence bumaine consideree dans ses incessanles

metempsycoses, le Sansara.

(2) On dil : les cinq preceptes, les huit preceptes et les dix preceptes. Les cinq preceptes
sont :

lo Ne pas tuer les etres vivants ;

2o Ne pas commettre de larcin ;

3o Ne pas commettre d’adultere ;

4“ Ne pas mentir ;

5o Ne pas boire de vin ;

Ces cinq preceptes sont en rapport avec les cinq vertus correspondantes : I’humanite, la
prudence, la justice, la sincerite et I’urbanite.

On en ajoute trois qui, joints a ces cinq, comptent au nombre des huit preceptes :

6o Ne pas s’asseoir sur un grand lit ou siege large et eleve.

7o Ne pas porter de fleurs ou de rubans sur ses habits ;

8o Ne point se livrer aux chansons, aux danses, aux comedies.

Les deux suivants sont encore enonces comme completant le nombre dix ;

9° Ne pas porter a ses mains d’ornements precieux d’or et d’argent ;

IQo Ne pas manger au dela de midi. Tels sont les dix preceptes que les aspirants a la qualite
de Samaneen doivent observer. On les nomme les dix preceptes religieux

(Foe koue ki, op. cit.).

Rituel fundraire

6', 'ocr', 'review', false),
(115, '82', 'https://archive.org/download/lerituelfunerair00dumo/page/n115.jpg', '82

REVUE INDO-CHlNOISE

Fig. 65

Puis on apporte des objets votifs en papier, que Ton brule
en disant :

« Que les ames, dans les enfers, obtiennent I’indulgence et
le pardon. Je suis X..., fds reconnaissant ; mon pere, aujour-
d’hui defunt^ aimait pendant sa vie les beaux vetements, les
barres d’or et d’argent, les cbevaux, les barques ; afin de lui
temoigner ma piete liliale par dela le tombeau, j''ai reuni ici
des objets precieux en papier de differentes couleurs, et je
les confie a la llamme qui va les transformer, detruire leur
materialite et les faire parvenir dans le sejour des ombres.
Que les papiers bleus deviennent des habits bleus, le papier
blanc, le papier rouge, des vetements blancs et rouges. Que
les proportions des choses soient augmentees, que le court
devienne long, que le petit, I’etroit, deviennent grand et large;
animees par la llamme que les choses lictives deviennent
reelles. La volonte transforme la matiere, ainsi Feau et le
feu transforment Fessence meme des choses. Que le Bouddha
permette aux Genies de faire revivre ces objets dans le sejour
des morts. »

Pendant cette priere, tout le monde doit se tourner vers
le Nord-Est. Quand c’est un bonze qui precede a cette cere-
monie il doit, pendant Fincineration, etendre vers le Sud-Ouest
sa main armee d’un flambeau et dire :

« Le feu brule et consume, c’est-a-dire qu’il transforme;
le papier se transforme en lumee, la fumee s’eleve dans Fes-
pace et devient Fair pur ; Fair pur s’eleve encore et devient
ether; Fether est incolore, Fether n’est rien que Fimmate-
rialite subtile et puissante. C’est Fessence meme du Bouddha,
Fesprit du Bouddha, c’est la lumiere eclatante, la lumiere
eclatante est la source de toute force latente, de toute puis-
sance certaine. »

11 prend alors un papier sur lequel il trace ce biia (fig. 65)
apres quoi il prend une empreinte du sceau dit Ma phong
(l)et dit;

« Que les vetements brules sur cette terre se trouvent
transportes au ciel, et y parviennent avec les sept qualites
precieuses, beaute, eclat, legerete, souplesse, elegance, couleur
et qualite. Que les ames les revetent et deviennent aussi bril-
lantes que le soleil, la lune et les etoiles. »

(1) Scean du cheval. En Cliine on dit PHt-ma, le cheval divin. C’esl un signe que

i’on appose sur les papiers ou olTrandes qu’on doit incinerer.', 'ocr', 'review', false),
(116, '83', 'https://archive.org/download/lerituelfunerair00dumo/page/n116.jpg', 'RITUEL FUNBRAIRE DES ANNAMITES

83

Nam mo tarn man da mot da nam ban ya na con lu ki te, soa ha.
Nam mo phdt da ija.

Oum tat dia ho xuong chi de ly ban cat ly ba tat dat bo yo li, soa ha.
Oum, ho to ho to xa ya muc khe, soa ha.

Nous avons dit en parlant de rorganisation des convois funeraires qu’il y avail

Ila-noi des particuliers, sortes d’entrepreneurs de pompes funebres, qui se
chargeaient de tous les details et fournissaient les accessoires el les personnages
necessaires, selon I’importance que Ton voulait donner a la ceremonie.

Les pauvres gens, il est a peine besoin de le dire, n’ont jamais affaire a ces
industriels et s’occupent eux-memes, aides de leurs parents et de leurs amis,
des preparatifs funebres. Ils louent simplement des coolies pour porter le
cercueil, a un prix debattu a I’amiable et base sur I’eloignement de la sepulture.
II existe a Ha-noi un tres curieux monument relatif a ces enterrements de
pauvres ; c’est une stele de marbre noir portant grave le texte d’une reclamation
de la population contre les exigences des porteurs funeraires. Les coolies de
la capitale s’etaient, a une epoque, en quelque sorte syndiques pour imposer
meme par la force, aux habitants, des conditions exorbitantes auxquelles ceux-ci
ne pouvaient se soustraire. Ils interdisaient aux coolies de I’exterieur de
venir oflfrir leurs services dans la ville. Les chefs de quartier, qui les toleraient,
y sont accuses de complaisances interessees. — Le document denonce egale-
ment les agissements des lepreux; ces miserables, loqueteux et repoussants,
envahissaient les maisons mortuaires, et pour contraindre h I’aumone ils
attachaient, a leurs moignons ulceres et hideux un cadavre de crapaud qu’ils
presentaient devant le visage, ou dont ils frolaient les mains ou le vetement
des personnes reunies pour les obseques. Ils agissaient de meme dans les repas
funeraires, dans les marches, partout ou se portait la foule. Lors de I’arrivee
des Frangais dans le pays cette repugnante coutume existait encore ; elle avail
resiste a toutes les ordonnances, a tous les moyens de repression. L’habitude
etait prise par les families, dans les circonstances de funerailles, de manage,
de banquet, etc. , de trailer a I’avance avec le syndic des lepreux qui a, dans
les leproseries, toutes les attributions d’un maire et de lui payer, pour la com-
munauLc, une redevance fixe moyennanl quoi les lepreux ne paraissaient pas.

La stele dont il est question est encastree dans la porte Dupuis, a deux metres
environ de hauteur au-dessus du sol ; une seconde portant le meme texte est
erigee dans la rue de la Mission, en face de I’ancien pretoire du tbng-doc. Elies
furent Tune et I’autre placees par ordre de Hoang-dieu, le tong-doc qiii se suicida
apres la prise de la citadelle de Ha-noi, et datent Tune et I’autre de la 32® annee
de Tij''-Dirc (1879).

Leur redaction est identique; en void la traduction ;', 'ocr', 'review', false),
(117, '84', 'https://archive.org/download/lerituelfunerair00dumo/page/n117.jpg', '84

REVUE INDO-CHINOISE

TRADUCTION DE LA STELE ENCASTREE DANS LA PORTE DU flsuve de la PuveM
(thanh-iia DITE PORTE DUPUIS, A HA-nOi

« Hoang (1) tong-doc de Ha-ndi et Ninh-binh et Hoang (2) tudn-phu de
Ild-noi.

(( An sujet d’une affaire grave.

« Dans une plainte a nous adressee, les lettres, notables et habitants ont
expose que, la population etant cornposee de gens de toxite provenance, n’est assu-
jettie a aucun des reglements ordinaires des communes; il en resulte que les
chefs de quartier ne peuvent recruter (comme portefaix et homines de peine) que
des gens sans valeur, qui n’apportent aucune vigilance dans la garde des postes
de surveillance nocturne, aucune activity dans les rondes de police.

Ceux qui font profession de porteurs dans les enterrements, sans considdrer
la facilite ou la difficulte de la tdche, la longueur ou la brievetd du trajet a faire,
imposent, meme par la force, aux families en deuil qui ne peuvent s’y soustraire,
des conditions de salaire exorbitantes et inacceptables .

« La 32^ annee de Tip-clwc un pauvre habitant de la rue des

Changeurs, nomin^ La-khai-trqi, perdit son enfant agi de six ans; il fit venir
quatre porteurs pour le cercueil, mais ces gens exigerent qu’il prit huit porteurs
et qu’il pay at 24 ligatures. La famille, n’ ay ant pas cette somme, fut obligee de
faire une collecte dans le quartier, sans quoi elle n’aurait pu faire enterrer
V enfant.

« Cette meme annee, dans la meme rue, un nomme Le-tien vint a dicdder; le
convoi ne necessitait que neuf qiorteurs. Us exigerent 30 ligatures. La famille,
trop pauvre, ne put accepter ces conditions et engagea des porteurs Grangers
{d la ville) ; mais lorsque ceux-ci se presenterent , les porteurs du quartier les
accueillirent par des voies de fait ; il y eut bataille et les gens reunis pour les
obseques, effrayes, s’enfuirent. La famille fut obligee de vendre (des objets) et
d’emprunter pour r6unir la somme exigie par les porteurs.

(( Le premier mois de la meme annie, un habitant du hameau de Thuqn-my,
nomine Tue, pauvre homme exergant la profession de laqueur, ayant perdu sa
femme, voulait louer huit porteurs, mais Us exigerent 30 ligatures. N’ayant pu
r^unir cette somme, il fut contraint de se vendre lui-meme jjour quelques anuses
a fin d’obtenir, sur son travail futur, une avance d’ argent suffisante pour faire
transporter le cercueil de la morte.

« Le meme mois, dans le meme hameau, une femme nommie Thi-cham
perdit un parent ; elle fit venir quatre porteurs qui exigerent 40 ligatures.

« On voit, par ces exemples, quel scandale causent incessamment ces gens
indisciplines.

(1) Hoang- Dieu qui defendit Ha-ndi centre les Fran?ais et se pendit lors de la prise de la
citadelle.

(2) Hoang-hihi-Xu-ng.', 'ocr', 'review', false),
(118, '85', 'https://archive.org/download/lerituelfunerair00dumo/page/n118.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

85

<( En examinant attentivement la situation, on reconnait que la responsa-
bilite en incombe aux chefs de quartier.

(( La plainte vise 6galement les mefaits des lepreux.

« Dans les circonstances de manage ou d’obseques, Us se pr6sentent jusque
dans les families. Les jours ordinaires. Us encombrent les marches et les
debarcaderes de jonques et de radeaux. Ils attachent d leurs membres des choses
immondes dans le but d’arracher aux gens, par le degout, ce qu’il leur plait
d’exiger. A la fin de I’ann^e, ils s’introduisent dans les maisons et reclament
une somme de trois ou cinq ligatures et, si on la leur refuse, ils se livrent d
■ des actes repugnants et bldmables.

« Les lettres, notables et habitants nous demandent de donner des ordres, dans
la ville et dans les faubourgs, afin que, dans les fun^railles, il soil Icnu compte
seulement de la volonti des families ; que des porteurs etrangers, quelle que soil
leur provenance, puissent librement donner leurs services et que les salaires
soient ainsi fixis :

« Enterrement dans I’interieur de la ville, 4 liens par porteur ;

« A I’exUrieur de la ville, 5 ticns ; si la longueur du trajet necessite tout
un jour d’ occupation, la somme sera portee d 7 Hens. Les engagements seront
traites d Vamiable en toute liberte.

« Ils demandent aussi qu’il soil fait defense expresse aux porteurs des enter-
rements et aux Upreux de renouveler les anciens abus, afin de retablir la correc-
tion dans les habitudes publiques .

(( Enfin, que les lettres et notables soient autorises d ouvrir une souscription,
pour qu’une table de pierre portant graves les termes de notre decision soil erigee
sur une des voies principales de la ville, et en face du pritoire du magistral. Afin
que chacun en puisse prendre connaissance.

« Eti examinant les termes de cette supplique, il parait evident que les chefs
de quartier se sont entendus avec les porteurs et n’ont pris aucune mesure
d’ordre contre les lepreux. C’est ainsi que de mauvais precedents out pu se
produire et s’etendre, ce qui est tres regrettable.

«r II convient done d^ accepter les propositions qui nous sont jiresentees et de
prendre des mesures s4veres contre les abus : notre decision sera notifiee aux
notables et proclamee dans les rues, afin de mettre un terme aux agissements des
porteurs fun^raires et des lepreux. Chacun, dorenavant, devra comprendre
clairement {son devoir), se confer iner {a nos instructions), et ne plus ''molester
personne.

« Si, malgre ces recommandations severes, quelqu’un continuait, dans quel-
que endroit que ce soil, les errements passes, il faudrait le denoncer et non seu-
lement le coupable et les notables seraient gravement punis, mais le huyen
serait rendu responsable sans qu’il puisse facilement se disculper.

(( Cette grave decision a 4te prise en vue de Vordre. N’epargnez pas le papier
pour la faire connaitre et pour la faire executer par tons les lettres et notables.', 'ocr', 'review', false),
(119, '86', 'https://archive.org/download/lerituelfunerair00dumo/page/n119.jpg', '86

REVUE INDO-CHINOISE

(f a a gauche, ordre donne aux sous-prefets de Tho-xwcrng et de Ytnh-thugn.

(( 12^ jour du 4® mois de la 34’’ auntie de Tie-dwc.

(( La teneur de cette decision sera porUe par le sous-prefet de Tho-xwo-ng d la
comiaisance dcs indigenes el des Chinois, pour avis et oMissance et aux lettres et
aux notables des huyms de Tho-xwo''ug et de Vmh-thuan, pour qu’il soit grave
siir une table de pierre que Von scellera a gauche de la porte de Thanh-hd, afin
d''en assurer d perpM''uite V execution respectueuse. »

BANQUET FUNERAIRE

On I’appelle : le repas « en remboursenient des dettes de la bouche » (tra no’
mieng).

Au retoiir du cimetiere, les parents, les amis, les voisins du mort qu’on vient
d’inhumer, les gens de son gidp ^ (1) et les notables de la commune sont
convies par la famille a un banquet funeraire qui a lieu generalement sur le
champ, i moins que la famille n’y soit pas pecuniairement preparee. Dans ce
cas, le repas est differe et reporte a une date ulterieure qui ne peut etre que
le cinquanti^me jour, ou bien au premier anniversaire.

Le repas funeraire constitue une obligation, a laquelle on ne peut se sous-
traire qu''i la condition d’etre absolument prive de ressources et dans une situa-
tion d’indigence notoire. La famille de condition seulement ordinaire, qui
manquerait a cet usage, tomberait sous le mepris public car le repas fune-
raire fait partie du cube des ancetres. II a pour intention de rendre d’un seiil
coup toutes les invitations a diner dont le defunt a pu etre honore de son vivant ;
de la cette appellation speciale : en remboursement des dettes de la bouche. On
I’appelle aussi, pour le meme motif, repas de la pieU filiale.

Quand tous les invites sont reunis, la famille en deuil s’avance en gemissant
et se prosterne devant eux, pour les remercier d’avoir assiste aux funerailles.
Cette formalite est attendue par les convives comme signal du commencement
du repas, chacun alors se place. Les membres de la famille se tiennent debout
derriere les convives, leur versent k boire et veillent a ce que rien ne manque.

A la fin du repas chacun revolt et emporte chez lui un pain special fait de riz
gluant pile qu’on appelle bdnh gidy, et un gateau de hachis de viande et de

(1) Le gidp est une association de gens d’un meme village, reunis dans un but d’assistance
mutuelle. Cette societe, fortement solidarisee, et strictement hierarchisee d’apres Cage de ses
membres ou leur anciennete d’inscription, est une veritable puissance dans la commune. Le
giap tient, pour ses membres, un registre d’etat civil oil sont inscrits seulement les enfants du
sexe masculin. II a une caisse sociale dont le capital est inalienable. Dans les ceremonies funebres
concernant leurs co-societaires, les membres du giap se chargent de tous les details de I’inhu-
mation ; ils creusent la fosse, fournissent les porteurs, reparent s’il en est besoin le chemin
qui conduit de la maison du mort au cimetiere ; ils se substituent a la famille absente et paient
sur les revenus de la caisse, les funerailles des membres pauvres.

Cette institution est d’origine chinoise.', 'ocr', 'review', false),
(120, '87', 'https://archive.org/download/lerituelfunerair00dumo/page/n120.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

87

peau de cochon, enveloppe d’une double feuille de sycomore ou de bananier,
qu’on appelle nem. Quand im des notables de la commune^ ou bien un membre
du giap auquel appartenait le defunt se trouve empeche d’assister an banquet
funeraire, la famille fait porter a son domicile un bank gidy et un nem.

On en doit porter egalement au domicile des voisins et des amis qui ont fait
a la famille, a I’occasion du deces, des cadeaux en nature ou en argent des-
tines a lui venir en aide dans les frais occasionnes par les funerailles; ces cadeaux,
tres en honneur, sont consideres comme un temoignage de vives condoleances
et obligent moralement la famille qui les regoit a faire un cadeau en retour,

Les gens qui font enterrer un des leurs dans un village etranger, peuvent se dis-
penser du banquet funeraire car ils n’ont pas a rendre, aux habitants du village,
une politesse dont jamais le defunt n’a ete I’objet de leur part ; toutefois, ils
doivent racheter la coutume a beaux deniers comptants, au profit de la caisse
communale. II y a trois prix de rachat selon la fortune de la famille : cent, soi-
xante et trente ligatures. Racheter la coutume du repas funeraire se diimua ma.

L’usage veut que chaque annee, dans les families aisees, on recommence le
banquet a la date anniversaire des funerailles, ce qui ne manque pas de com-
pliquer I’existence de ceux qui ont eu a deplorer de nombreux ddces dans
leurs ascendants ou collateraux. Cette coutume est surtout entretenue chez les
mandarins, car les administres peuvent difficilement se dispenser d’accepter la
gracieiise invitation dont ils sont, dans la circonstance, honores, et qui les
oblige d’y repond re par I’envoi d’un cadeau qui ne pent pas etre mesquin.

Ce repas anniversaire du denil differe peu du repas des funerailles ; les
invites, en entrant dans la maison, vont saluer I’autel des ancetres et deposer
leurs presents aux pieds du chef de la famille qui se tient debout sur le cote
de I’autel domestique et repond aux saluls. Quand tout le monde est au com-
plete le chef de famille s’avance et, se couvrant la bouche d’une des longues
manche de sa robe de deuil, il prie ses invites de se mettre a table ; apres quoi
il se retire et ne reparait que pour reconduire les convives lesquels remportent
chez eux des gateaux enveloppes d’une etoffe blanche.

LES TOMBES

Tons les Annamites pratiquent I’inhumation ; ils ont trois manieres d’etablir
les tombeaux.

La premiere se nomme Phan elle consiste dans I’elevation d’un tumulus
plus ou moins considerable dans lequel on creuse ensuite la fosse.

La seconde se nomme Trung le tumulus est eleve sur le cercueil preala-
blement depose sur le sol.

La troisieme est la plus repandue, on I’appelle Mg c’est la fosse creusee
a meme le sol naturel.', 'ocr', 'review', false),
(121, '88', 'https://archive.org/download/lerituelfunerair00dumo/page/n121.jpg', '88

REVUE INDO-CHINOISE

Lc plus ancien tombeau qui, anotre connaissancedu moins, existeau Tonkin,
est celui dela princesse My-hwmg 3^^^, fille et victime du roi Yen-diro’ng
^ 3E qui regnait a Co-loa au m" siecle avant notre ere. Le lieu

exact de la sepulture n’est pas indique, mais I’enceinte et le petit temple
funeraire existent encore a C6-loa, et se font remarquer par un banian colossal
qui a^ dans sa croissance, englobe la magonnerie d’une porte a tel point que
Ton passe, pour penetrer dans I’enceinte, au travers du tronc de I’arbre.

Dans la province de Bac-ninh dont le territoire fut, des Tantiquite, le theatre
d’evenements historiques remarquables, des temples eriges dans la plaine et au
pied des collines marquent I’endroit ou furenttues et, dit-on, inhumes, des heros
annamites et chinois ; mais, la encore, le tombeau se confond avec le temple.

11 faut arriver jusqu’au vine siecle pour trouver, avec le tombeau du roi
Phung-hmng un veritable type de sepulture antique annamite : Phung-

hu-ng ne fut pas a proprement parler un roi, ce fut un homme de guerre, d’une
force et d’une vaillance exceptionnelles qui parvint a chasser, vers I’an 768, le
gouverneur chinois de Dai-la (1) et qui administra pour son propre

compte le territoire de Giao-chau pendant sept ans. Son administration parut
a ce point douce et paternelle qu’il fut, apres sa mort, honore sous le titre de
Bu-cdi-dai-vwcrng c’est-a-dire le grand roi pere et mere, ce

titre donnant a entendre qu’il avait ete a la fois le pere et la mere de son people.
Aujourd’hui encore, apres plus de douze cents ans, les villages de Kim-ma
^ de Van-phuc ^ iffS et de Giang-vu ^ qui sont, non loin du
Jardin Botaniqiie de Ha-noi, a peu pres tout ce qui reste de I’antique Dai-la,
ont conserve le culte de sa memoire, en ont fait leur Genie local et venerent
sa tablette dans leur maison communale. Le tombeau de Bo-cai-dai-vu''O''ng
existe encore ; il emerge des rizieres qui s’etendent a gauche de I’ancienne
porte do So-n-tay, a Ila-noi; ombrage de gros banians, il a la forme banale d’un
massif autel de magonnerie, derriere un mur ecran, sans aucun ornement,
sans line seule inscription. Ce n’est pas un monument digne par lui-merne
d’attirer I’attention, mais c’est le plus ancien tombeau d’un roi du pays, d’un
Annamite qui a eu la gloire d’arracher pour un temps le Ha-noi du vine siecle
aux mains des Chinois; a ce titre la, on pent regretter qu’on ait justement
choisi son voisinage immediat pour y placer le depotoir de la ville.

Nous avons encore un type analogue de sepulture annamite dans le tombeau
du roi guerrier Dinh-thien-hoang celui-ci est du xi® siecle :

Dinh-bo-lTnh ancien chef de partisans et liberateur du territoire

annamite dont il se fit proclamer roi sous le nom de Dinh-thien-hoang, voulut

(1) f>ai-la ou l^a-tlianh fut I’embryon de Ha-noi, sou origine se reporte aux premiers siecles
de notre ere; elle fut reconstruite sur un plan grandiose par I’illustre Gao-bien au commence-
ment du ixc siecle. D’importants vestiges existent encore, entre autres le grand rempart du
Nord appele, par un anacbronisme injustifiable, la digue I’arreau.', 'ocr', 'review', false),
(122, '89', 'https://archive.org/download/lerituelfunerair00dumo/page/n122.jpg', 'RITUEL PUNERAIRE DES ANNAMITES

89

etre inhume au milieu du site grandiose ou il avail etabli sa capitale, et qui
est aujourd’hui le territoire du village Truang-yen dans le huyen de

Gia-vien ^ ^ (Ninh-binh), son cercueil fut hisse au sommet d’une montagne
rocbeuse, abrupte^ couverte d’arbres et de broussailles, difficilement accessible,
qu’on appelle le mont de la Selle de Cheval (Ma-yen-scrn), et enterre

dans un chaos de rochers. On construisit dessus un autel de magonnerie, a
chevet arrondi, de la forme du tombeau de B6-cai-dai-vuo''ng, que rappellent les
autels en plein air qui pullulent dans les campagnes du Delta. Sur la droite,
une table de pierre brute est scellee verticalement sur le sommet d’un rocher,
et presente une laconique inscription funeraire redigee par le roi Minh-
manh ^).

Au pied de la meme montagne, un enclos de maconnerie ouvert sur deux
faces par une large bale sans portes renferme, avec quelques autels, un simple
tumulus gazonne surmonte d’une stele.

C’est le tombeau des rois Le ^ de la dynastie anterieure. Aucun caractere
de richesse ou de grandeur ne signale cette sepulture royale, qui date du
siecle, le site seul est admirable de sauvagerie. Nous devons toutefois
ajouter que les anciens palais des rois de ces deux ephemeres dynasties, trans-
formes en temples a leur memoire, renferment des temoignages remarquables
de la piete des generations.

Les neuf rois de la dynastie des Ly qui regna de 1010 a 1225, sont

inhumes dans la foret de Binh-bang entre Ila-noi et le phu de Tir-so’n

-^lii Ifi'' (Bac-ninh). Bien que d’imposants tumulus se rencontrent dans cette
foret sur les territoires designes officiellement comme recelant les sepultures,
et a proximite des temples funeraires qui ont ete eleves a chacun de cos rois,
on ne saurait affirmer que ces tumulus sont des tombes royales. L’bistoire, en
effet, dit expressement que les emplacements des sepultures ont ete tenus
secrets, afin de soustraire les cendres des rois aux profanations qui peuvent,
dans certains cas, accompagner les guerres d’invasion et les revolutions dynas-
tiques.

Les rois Le sont inhumes dans le Thanh-hoa, les Tran ^ sont a llu-ng-nhan
les Nguyen sont a Hue.

Ces derniers seuls possedent des tombeaux vraiment royaux; ce sont de
veritables domaines avec temples, habitations pour les veuves du monarque
defunt, portiques, terrasses, pouts, pavilions, bassins, steles monumentales,
statues de sages, de guerriers, de chevaux, d’elephants. Ces pares funeraires
sont a ce point comparables aux necropoles imperiales chinoises de la dynastie
des Minh, qui se trouvent entre Peking et la Grande Muraille, que I’influence
de ces dernieres sur les premiers parait manifeste.

Les tombes des simples particuliers sont des mo ; c’est, comme en Europe,
la fosse couverte d’un tertre sur lequel on laisse pousser le gazon. Une petite', 'ocr', 'review', false),
(123, '90', 'https://archive.org/download/lerituelfunerair00dumo/page/n123.jpg', '90

REVUE INDO-CHINOISE

stele d’un pied de hauteur donne le nom de I''inhume. Les gens riches, les
mandarins, selon leur degre de fortune, construisent sur la fosse un bloc de
maconnerie de briques qui peut affecter des formes differentes.Les plus simples
se reduisent a un rectangle oblong, de la forme et de I’epaisseur de nos dalles
funeraires; d’autres s’elevent jusqu’a un metre au-dessus du sol et olfrent
I’aspect d’une toiture a deux pentes. II en est aussi de circulaires, ceux-ci
sont toujours tres bas ; ils portent, du cote des pieds et dans la tranche,
line excavation carree qui sert a abriter les baguettes d’encens lors des
offrandes rituelles ; cette excavation est double lorsque la sepulture contient
deux corps.

II est encore des sepultures en forme d’autel, avec ou sans chevet, mais elles
sont tres rares et on ne les rencontre jamais dans les cimetieres communaux.
Dans les cimetieres qui ne renferment que des mo, les tombes sont pressees,
disposees sans ordre et leur orientation, variable pour chacune d’elles, est deter-
minee par le geomancien d’apres les indications fournies par Page, la date
de naissance, celle de la mort du defunt.

Les cimetieres communaux ne sont pas les seuls lieux de sepulture; on
rencontre des tombes dans les jardins, dans les rizieres, sur le bord des che-
mins et surtout dans les anses et sur les petites iles ou presqu’iles des lacs et
des etangs.

Quand on proceda, au Jardin Botanique de Ha-noi qui occupe I’emplacement
des palais et des monuments publics de Thang-long ^ aux travaux de
terrassement necessites par le trace des allees et le vallonnement des pelouses,
on mit a decouvert la sepulture d’un general annamite du commencement du
siecle. Par un sentiment naturel de convenance la sepulture fut respectee; bien
plus, on construisit un tombeau sur le plan des monuments funeraires chiriois
dits en fer a cheval. Ces tombeaux, repandus en Cochinchine ou ils sont dus
a I’infiuence des Chinois de Cho''-lun sont inconnus au Tonkin.

Les tombeaux de person nages un peu considerables sont le plus souvent ici
de forme rectangulaire, entoures d’une balustrade ou d’un mur ajoure, pourvus
d’un autel de maconnerie et parfois d’une stele dedicatoire ou commemorative.
On peut considerer comme le type du genre le tombeau de I’ancien tong-doc de
Bac-ninh qui se trouve aupres de cette ville, sur la route de Ha-noi.

Certains pieuxlaiques, surtout des femmes, se font inhumer dans le voisinage
et parfois aussi, en payant un droit au monastere, dans le cimetiere meme des
temples bouddhiques ; ces tombeaux, malgre leurs pretentions, presentent un
caractere plus somptueux que religieux; les traditions et les reglements
bouddhiques sur la matiere n’y sont pas respectes. II existe, aupres de Ha-noi,
une tour bouddhique a neuf etages erigee sur le tombeau monumental de la
femme d’un interprMe saigonnai''s (pi. 36).

Le mode de sepulture Phan, dans un tumulus prealablement eleve au-dessus
du sol, rappelle les tombes des anciens mikados, des empereurs chinois et des', 'ocr', 'review', false),
(124, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n124.jpg', 'I. x.

TumiLilmh d''liiii.'' dc S.ui^''iiii an li’iiijili.'' ije lafii-|iliai a Hanoi.', 'ocr', 'review', false),
(125, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n125.jpg', '‘ ■■4''

eaTiwA^?w''t arrcr - mt/''JKiv^. aan^'' i

~jtj^

:T1) ,- J7

r- - :

,''-■ ■'': !f, - « . A''"'' ” ■ s ■ -*''■

. ^ ki!£CPoh dm

'' < . < \r- • '' '' • ^TKt ''J .»-ww •••» -• — -T^ _s» •# . ■ _ , • ■ ''

•- ''^.t^m ''4''^or4> c/;iJ .?^nir''b44l4'' $jat^ m

. « ^ ’ tz^ ^ i. . > . ■z,nL r isi/liSi I''ri li

fiB^2 ‘gsg^od gt^b xr/6fi !iiq@p^B4j

•V.^'' . r V- i V

?50% Kiok; ''■*■

liiM ■'' irvi

iiM ■■'' Jr.’''i . Ik-‘i£!b

}tl\^kHtl ft aiH < JKk£ r\

* sj '' irr^ ‘ -ilf

. ''mM{S^‘ j>'''''' ’"■ alY^''''''M{0#-4Ufi!jj^^

■,. u £''J>iY?^yi <.''fflll »no''t> >^^318,1

fe.li''

--’X .''!^- ''''4'' I''i ''''4’^''n'''' ..'' ■.''i,i||!l^„

■. • ..!''• ■ *:''ym ■.“r\-3]fifV r&^sifjnjv ^.. . .,, ,

‘''iiK ''^f*jta''<f '' 1. ''I'' ’ r&k- ,i/^f?;GY 4*

i- »*', 'ocr', 'review', false),
(126, '91', 'https://archive.org/download/lerituelfunerair00dumo/page/n126.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

91

derniers rois annamites. On pent considerer comme appartenant h ce genre de
sepulture, le cenotaphe qu’a fait construire pour lui S. E. Hoang-cao-khai,
ancien vice-roi du Tonkin dans son domaine de Thai-ha tan ap
aupres de Ha-noi. Le tumulus, de forme polygonale, soutenu par des murs de
pierres calcaires soigneusement taillees, et recouvert d’une plateforme dallee de
marbre noir et blanc, i laquelle on accede par un escalier de pierre, s’eleve au
milieu d’une enceinte egalement dallee de marbre. Une double rangee de statues
de pierre representant des sages, des guerriers, des chevaux caparagonnes,
dans Tattitude consacree par I’usage hieratique.chinois, parait en garder I’acces.

Les tombeaux des bonzes s’appellent Thap c’est la transcription chinoise
du Sanscrit Stupa (Stoupa) (1).

Ce sont des tours quadrangulaires ou hexagonales comprenant, selon la
hierarchie sacerdotale du bonze inhume, un, deux ou trois etages, sans le sou-
bassement et la coupole ; celle-ci est k double courbure et est generalement
surmont4e d’un lotus ou de la gourde emblematique.

II y a deux classes d’etudiants religieux : les sw chu et les sur bdc; il y a trois
classes de bonzes : les sw ong, les sip cu et les sur to.

Les deux classes d’etudiants n’ont droit qu’a une sepulture ordinaire, avec
un tombeau en magonnerie d’un pied de hauteur, de la forme, assurent les
bonzes, d’une feuille de bananier (Id chuoi); en realite ces tombeaux n’ont avec
la feuille du bananier qu’une ressemblance tres loinlaine, ils sonl de forme
allongee et presentent I’aspecl d’une dalle couverte reposant sur un parement
rectangulaire. Les bonzes de 3^ classe (sm ong) n’ont pas droit au thap, mais
on leur en erige cependant lorsque leur piete et leur charite ont ete edifianles.

Les bonzes de 2® classe (sir cu) ont un thap de deux a cinq etages, et ceux
de If® classe (sir to) un thap de cinq 4 sept etages. II convient d’ajouter que dans
ces edifices le soubassement est compte pour un etage et la petite coupole pour
un autre (pi. 37).

La tradition bouddhique vent qu’on incinere les corps, mais cette tradition
transportee dans les pays chinois se heurta a I’inexorable loi du respect des
cadavres et ne put la vaincre; on n’incinere done pas au Tonkin. Toutefois,
pour rappeler sinon pour satisfaire la tradition orthodoxe sans enfreindre les
lois de I’Etat, les bonzes inhument d’abord les leurs dans une sepulture pro-
visoire puis, lesexhumeni trois ans apres, lorsque les parties molles du cadavre
ont disparu. Les ossements alors sont incineres et les cendres introduites dans

(1) Les bouddhistes distinguent plusieurs series de stoupas, les uns servent de sepultures
et les autres de reliquaires, d’autres enfin sont des monuments glorificatoires ; ces derniers
ont onze etages quand ils sont dedies a des Pratyeka Bouddhas, ils en ont treize quand ils
sont dedies au Bouddha. Les simples auditeurs de Bouddlia ou S’rdvakas en ont deux, ou
trois, ou quatre seulement. Ce sont des tours en pierres ou en briques de formes dilTerentes.
Ils pullulent aux Indes, ou As''oka en aurait fait construire 84.000, rien (jue pour y placer des
reliques du Bouddlia.', 'ocr', 'review', false),
(127, '92', 'https://archive.org/download/lerituelfunerair00dumo/page/n127.jpg', '92

REVUE INDO-CHINOISE

le lhap. Encore, Tautorite annamite n’autorise-t*elle pas toujours ces incinera-
tions partielles, le cas s’est recemment produit pour un bonze du monastere de
Hoang-an au village de Quang-ba ^ sur le grand Lac de

Ila-nOi; les ossements durent etre introduits entiers dans le tombeau definitif.
Les monuments de forme hexagonale peuvent contenir six sepultures, une pour
cbacun des cotes : cette mesure est manifestement dictee par un principe d’eco-
nomie car les religieux celebres, pour la sepulture desquels I’argenl n’a pas
manque, ont cbacun leur tombeau individuel qui est, dans ce cas, quadrangulaire.

L’endroit ou Ton pent examiner le plus facilement les divers modeles de tom-
beaux religieux et laiques est, a Ha-noi, le monastere de la Repartition des Lotus
(Lien phai tir) situe sur la route de Hue. Ce monastere, qui date de
1732, contient dans ses jardins tons les genres de sepulture.

Le troisieme predecesseur du superieur actuel des bonzes de Lien phai fut, si
nous en croyons un temoin oculaire, incinere apres sa mort par derogation a
la coutume; « et seule, ajoute pieusement le dit temoin, la langue du saint
homme se retrouva intacte aii milieu des cendres ». Ces cendres furent reparties
entre deux bonzeries ; la part attribuee i Lien phai est renfermee dans le thap
qui se trouve a gauche et en avant de la porte d’entree du temple. C’est un
monument hexagonal dont les six panneaux superieurs portent ces mots ; dqu
quang thap tour funeraire de Deu quang et Pha dong thap

sepulture collective.

Fig. 68

Cette deuxieme inscription nous avertit que le bonze n’est pas seul dans ce
tombeau ; en effet, cinq religieux, ses disciples, occupent les cinq autres cotes
de rhexagone.

Le thap le plus remarquable de ce cimetiere monastique est celui du fon-
dateur, qui etait fils du vice-roi Trmh Tien-quang il est etabli,

avec buit autres, sur un tertre eleve d’environ trois metres au-dessus du sol
environnant, au chevet du temple. La tour est en pierres taillees, d’un style
tres pur ; les autres sont en magonnerie de briques.

Les noms des bonzes inscrits sur les steles ou sur le tbap sont leurs noms de
religion, par exemple :

Minh-lien-thap : Tour ou stoupa du {bonze) Lotus lumiMUx.

ThIEN-D|NH-NI-THAP : Tour ou stoupa de la (bonzesse) Decision

celeste.', 'ocr', 'review', false),
(128, '93', 'https://archive.org/download/lerituelfunerair00dumo/page/n128.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

93

Le motm place apresle nom, indique le feminin.

L’usage veut egalement que les divers panneaux des tours funeraires soient
ornes d''une lettre sanscrite prise dans la phrase consacree : Oum ma ni bat
min hong (fig. 68).

Ces caracteres, que nous avons deja rencontres au cours de cette etude,
sont deformes au point d’etre difficilement reconnaissables pour des indianistes.
De plus ceux qui^ ayant un son nasal, sont surmontes de I’anuswara ou de
I’anunasika, presentent ce signe exagere et d^forme de telle sorte qu’il rappelle
la forme assignee aux elements ether et vent, dans la pierre symbolique qui
recouvrait certains tombeaux religieux dans I’lnde.

(( Suivant le Fa horn wen kiu, Ton n’eleve pas de tours ou de stoupas sur la
tombe des religieux ou des laiques, mais on y place de simples pierres qui,
par leur forme, representent les cinq elements : 1’ ether, le vent, le feu, I’eau
et la terre, et consequemment le corps humain qui en est forme. On les
nomme aussi stoupa par analogie. La figure 69 jointe d cette explication donne
une idee de la forme assignee a chaque element.', 'ocr', 'review', false),
(129, '94', 'https://archive.org/download/lerituelfunerair00dumo/page/n129.jpg', '94

REVUE INDO-CHINOISE

(( Le plus bas ou la terre est sur une plaque rectangulaire ; I’eau, immedia-
tement au-dessus, occupe un cercle ; le feu, un triangle ; le vent, un croissant ;
et Tether, un cercle plus petit termine en pointe. Au lieu des noms chinois,
on inscrit aussi sur ces differentes parties du stoupa, des lettres sanscrites
qui sont Tabreviation du nom Sanscrit de chaque element : kha, Tether ; ka,
le vent; ra, le feu; va, Teau; o, la terre (?). En y joignant une sixieme
syllabe, ma, ou sa, pour la connaissance ou la pensee, on a les noms des
six elements et une formule dont Tefficacite est immense. On parle encore
d’une espece de tour appelee stoupa a vue, et d’une formule qui a la vertu
de garantir a jamais des trois mauvaises voies (Tenfer, la condition de brute
et celle de demon); beaucoup de gens la vantent; mais cette formule ne se
rencontre pas dans les textes sacres ; c’est une invention des temps posterieurs
et dont on ne connait pas Tusage (1). »

Si Ton examine avec attention la forme des tombeaux des bonzes annamites,
on est frappe de la ressemblance qu’ils presentent^ dans leur ensemble comme
dans la division des etages, avec la figure des cinq elements que nous avons re-
produite plus haut. L’analogie de cette figure avec les tombeaux des religieux
japonais est plus saisissante encore; ainsi qu’on le verra par le dessin de la
lig. 67 qui represente un tombeaudu cimetiere d’Osaka. Convient-il de deduire,
de ces analogies, qu’une intention symholique a decide la forme hieratique
des monuments funeraires religieux au Tonkin? Bien que nous inclinions a
le croire, il ne nous appartient pas de le decider. Les bonzes, en tons cas,
n’ont actuellement aucune opinion a ce sujet.

Les bonzesses ont droit a la meme sepulture que les bonzes de meme
rang.

La tombe des serviteurs et servantes des bonzeries, inhumes dans le cimetiere
du monastere, est recouverte d’une petite coupolede magonnerie au ras du sol,
qui rappelle la forme des Jmi de ou hon n&n, sortes de couvercles en terre a
peine cuite dont les Annamites se servent pour couvrir et conserver le feu dans
les cuisines.

11 est interdit de creuser des puits a proximite des tombeaux, d’y ouvrir des
trancliees, et cela non point par crainte des infiltrations malsaines, mais afin
d’eviter la destruction des bonnes influences, qui rayonnent a Tentour et
assurent le bonheur et la fortune de la posterite du mort, en coupant, ainsi
qu’on le traduit ordinairement, la veine du Dragon.

Quand le fait se produit par hasard, il faut s’empresser de panser la blessure
du Dragon afin de prevenir des malheurs imminents; on y parvient gene-
ralement en versant dans le trou une infusion de go vdng (bois jaune) et en le
comblant avec de la terre.

(1) Foe koue ki, op. cit. pp. 91 et 92.', 'ocr', 'review', false),
(130, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n130.jpg', 'PI. 9,

Tolubeaux de bonzes au temple de LRbi-[>iiai, a Hanoi.', 'ocr', 'review', false),
(131, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n131.jpg', '■ r:i-

'' ■-. \v

eaTimMvr.?, m.<i aatJTiii.

T ■ ^ " ; , r''.i

ocnOixy los 3? niife lOJfwss''it] sb ,&dJxiffJi''i9^ J80 ooiJ(y.t?<qi>’| bfifftwp f3§iiiau''''fx r

.wiiiii, c'':: J!> ,io''!j,ao >'').Gfi Jnn''iL^ti elfJo? ob 33 Giti^nts''b

'' MKih^. N''h 3b J^lq fwj^b .16 Jj3K»''pp3 oi/''b noitfildo''Ij
i!i ;,»3Et{fi'''' rt^’t''up 39. 2£q .tnat-s on no^id 9l ;83bur.iTlo 893'' inaioni

•nAiiiffll - ! gti/ of) J6 clifi9lf''9:- i0 ''.3I Ifta.''ftfliCd’b 38 JOCiJi Si 3^11614

'' ''h '' •

^8^..^i%‘30 33''33^,a9i,;{iiir>^,ay.r;-ii-.u(.''03 3b ''js*UJ03no''3 ib >£i3iv.uor? li''n^ gloFE 383''»>f
i,;iii«T^K >0 ''fU''. , ‘GoJi''fOijE.b J[i3 ftl flJi o «b tt-''aCiaE''d 9j,;J^ flftpjToi b1 .1

,,. •; ., - '':- :ilG{> yWiiPB ■ nrfef^OG f10i]ins«9^ bI •etfGl

i ‘1. li.-.i \tt8 ’ v''.bjo ''(oi''1’3-..; .sb 6:^r.j:.J''i^qiJ0n suD onqb «b nibosinio;
•iiiii* • ''.f»f a3 . ''‘..’i vi: .f* i.y '';i; ''.u.-; tha^o?? m ia ^a3''}ifflr.c^|

■■'' ’ -.c ■ ,1 j''s5o§q3,3ijiqGil?k;^3n^

-JiD

/TOi/''Vb:HGW k or ■; :j3''b ,9|j^j^ra si Toq

• . /■^f i , ^ |(-V,,,.Y, ., , -.r ,..;r ■){. .,1 ''•; .'' inaq ''■•)r ,jetn.9m98^,

'' II'' '',.''.1 ''''’''»''i|i^. ii '' '' ,''l ''ll).:. •2?.’) ;,. ; \K-j uyfl/y''i '' P £3

AV.

"y;l I i roT: .-iluir'' ^;K‘"

• I,-'' uiy •■•.• ■''

• i» '' iL\:^i ''j '' I ■

1 1 •« At:u,t>

U'' ..?I-i , ;b--''vr

tiK. ..tb «''.
''. .;''’93i;

. ''v;.r

.''’:• -.ai''jiptf .^1

-I OH’*'';

I ''I''l''?) ii)kp '','' q^i.'' ''>

, i''.''f''/V'''''',*,''l . : . K- *K.

4itf **n I

. O.-i.V,;'',!

V j’kLv.''

.]£jV . •-.."■«l''', 'ocr', 'review', false),
(132, '95', 'https://archive.org/download/lerituelfunerair00dumo/page/n132.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

95

II est d’usage, quand I’operalion esl terminee, de presenter sur le sol meme
un sacrifice d’encens et de papiers votifs figurant des barres d’or, et de faire
I’oblation d’un coq cuit et d’un plat de riz gliiant.

Si, malgre ces olFrandes^ le Dragon ne guerit pas et qu’un malheur vienne k
fondre sur la famille, il faut se hater d’exhumer les ossements et de les inhumer
ailleurs.

C’est alors qu’il convient de s’entourer de toutes lesgaranties geomantiques,
car la fortune et le bonheur de toute la famille en dependent, non seulement
dans la generation actiielle mais encore dans les posterites futures. L’art dii
geomancien a done une importance de premier ordre dans les croyances
annamites, et nous ne croyons pas sortir de notre cadre en lui ccnsacrant
un chapitre special.

EXHUMATION

L’exhumation, par la famille, d’un corps isole et sa translation dans une autre
sepulture, s’opere avec un ceremonial plus simple que I’enterrement initial. Les
ossements, reunis dans le petit cercueil de terre cuite, sans coiivercle, et recou-
verts d’un papier rouge (1) sont places sur le brancard mortuaire que suivent
les parents les plus proches vetus de deuil comme pour les obseques.

II arrive parfois dans les villes importantes, comme Ha-noi, qu’un exode de
la population indigene d’un faubourg ou d’un village suburbain a lieu pour
cause d’extension de la ville europeenne. Des cimetieres, dans ce cas, sont
exhumes en entier et transportes ceremonieusement a I’endroit designe dans le
village de nouvelle formation. — A deux reprises differentes, dans le cours de
cette annee, plusieurs villages ont precede ainsi a la translation des restes de
leurs morts, et toutes les ressources du ceremonial des grands enterrements
ont ete deployees dans ces circonstances. On pent evaluer a dix mille le nombre
des Annamites qui accompagnaient les nombreux chars mortuaires, dont le
lent defde a dure chaque fois plus d’une heure.

Pour les exhumations en masse, chaque tombe est fouillee isolement et les
ossements qu’on en retire sont reunis dans un petit cercueil de poterie comme
pour les exhumations particulieres. Chaque famille vient reconnaitre les osse-
ments des siens et fait procMer au travail de terrassement.

La commune se substitue aux families eteintes et se charge des tombes
abandonnees. Afm de n’en pas laisser en arriere, de celles dont le tertre a disparu
par suite de I’effritement des terres sous les intemperies, la surface du cimetiere
est fouillee dans son entier, comme pour un defrichement.

Quand un fils, procedant a I’exhumation de son pere, veut s’assurer qu’il
n’y a pas erreur d’identite et qu’il n’a pas devant les yeux un squelette etranger,

(1) La couleur rouge eloigne les demons.', 'ocr', 'review', false),
(133, '96', 'https://archive.org/download/lerituelfunerair00dumo/page/n133.jpg', '96

REVUE INDO-CHINOISE

il se fail au doigt, au moyen d’un couteau, une legere blessure et laisse tomber
une goiitte de son sang sur un des os. Si cet ossement appartient a son pere, la
goutte de sang le tache et reste a la surface ; dans le cas contraire elle glisse
et tombe par terre.

Quand les os exhumes apparaissent jaunes et entiers, c’est un indice que la
sepulture etait bonne et que les descendants du mort, momentanement aux
prises avec des difficultes, les surmonferont et deviendront riches et prosperes.
11 faut, dans ce cas, retablir le tombeau au meme endroit. L’horoscope contraire
est indique par I’apparence grumeleuse et noiratre des os. II faut alors changer
la sepulture de place.

LA GEOMANGIE

DANS LA DETERMINATION DES LIEUX d’iIABITATION ET DE SEPULTURE

Pour comprendre ce que les Annamites entendent par la science de Bia-ly
Mbs, ou des influences terrestres, il convient de donner tout d’abord quel-
ques explications sommaires sur leurs idees concernant les lois naturelles.

La croyance en un Dieu supreme et unique n’existe pas chez eux, ils ont em-
prunte aux Chinois la majeure partie de leurs conceptions religieuses, qu’ils ont
plus ou moins modifiees, sans s’elever toutefois au-dessus de leurs mailres.

Les taoistes chinois et annamites ont, comme les Grecs, peuple de genies et
de divinites des deux sexes les planetes du ciel, les mers, les fleuves, les forets
et les montagnes de la terre. Ils croient a Timmortalite de Tame, a la transmi-
gration des etres, a I’existence d’une vie future, a Paction toute puissante d’un
monde invisible sur notre monde visible, et ils tremblent sans cesse devant les
mysteres de I’au dela.

Les ames de leurs morts sont soumises a dilferents etats avant de renaitre
parmi les vivants. Elies habitent certains lieux determines pour Pexpiation
ou pour la recompense, ou bien peuplent Pespace de leurs multitudes errantes;
les unes bienfaisantes, favorables aux mortels, les autres malfaisantes et contre
Pinfluence desquelles chacun, ici-bas, doit se tenir incessamment en garde.

La Genese annamite est celle des Chinois. A Porigine il n’y avait rien que le
neant ; de ce neant naquit le Grand Absolu ou thai circ Ce premier

principe, apres un temps de repos, respira; sa respiration crea le mouvement,
et ce mouvement respiratoire donna naissance au Grand Principe male (thai
dmo-ng ). Quand le Grand Absolu cessa de respirer, son inertie produisit
le Grand Principe femelle (thai am ^ ^).

Le mouvement recommenga, puis cessa de nouveau, et ainsi furent alterna-
tivement crees le ciel et la terre, le soleil et la lune^ chaleur et le froid, le solide
et le liquide, la lumiere et les tenebres, Phomme et la femme; chacune des', 'ocr', 'review', false),
(134, '97', 'https://archive.org/download/lerituelfunerair00dumo/page/n134.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

97

creations dans I’ordre actif on fort correspondant aux periodes de mouvement
du Grand Absolii, et chacune des creations adverses, c’esl-a-dire dans I’ordre
passif et faible, correspondant a ses periodes de repos.

Aiissitot leur creation, chaque positif rechercha son negalif et les principes
secondaires s’unirent par deux; ils s’accrocherent Tuna I’autre, s’attirant et se
reponssant mutuellement. sans se penetrer mais sans se disjoindre, et ils com-
mencerent ainsi une incessante serie d’evolutions giratoires qui donnerent
naissance k tous les etres, a tons les corps, a tous les fluides, a tons les biens, a
tous les maux.

Quand ces energies opposees et conlraires sont parfaitement equilibrees dans
leur antagonisnie, leur mouvement est regulier et il en resulte I’ordre et I’bar-
monie dans le monde. Quand Tune quelconque de ces energies a la predominance
sur I’autre, le mouvement s’altere, il y a disharmonie et desordre. G’est a ce
principe de dualite genesique, a ces accords d’effels par I’antagonisme des causes
que les Annamites d’apres les Chinois reporlent tout, aussi bien dans le
domaine physique que dans le domaine moral.

Ces deux energies creatrices, le dm et le dwang, sont figurees dans leur etat
d’evolution par une circonference coupee en deux parties egales, I’une claire et
I’autre sombre, par deux demi-cercles opposes (tig. 7i).

Pour I’application graphique de cette dualite genesique des forces actives et

passives de la nature, les Chinois imaginerent
un systeme de diagrammes compose d’abord
de 4, ensuite de 8 et enfin de 04 signes, qui
sont chacun la combinaison par 8 et par 6
de deux traits dillerenls, Pun continu —
representant I’energie male, et I’aulre brise

representant I’energie femelle.

Chacun de ces diagrammes correspond,
d’apres la proportion des lignes males ou
femelles qui les composent, a un element
celeste ou terrestre et possede egalement un
relatif, une accordance, dans le domaine de
I’abslraclion.

11 serait tres long et fastidieux d’entrer
dans le detail de I’application de ces diagrammes qui servent surtout aux
Chinois a determiner les proportions niimeriques de la nature ; aussi bien
n’avons nous a parler ici que de leur role dans les superstitions religieuses des
Annamites, et en particiilier dans leurs pratiques geomantiques.

La figure la plus employee par eux, comme talisman d’une irresistible
puissance, est la table magique de Phuc-hi ikm. qui comprend la serie des

Rituel fumraire

7.', 'ocr', 'review', false),
(135, '98', 'https://archive.org/download/lerituelfunerair00dumo/page/n135.jpg', 'm

REVUE INDO-CHINOISE

huil, trigrammes, et celle de Van-vircnig ^ ^ (1), qui represente les memes
signes dans nn autre ordre de succession (fig. 72).

Le geomancien annamile part de ce principe, que la lerre n’est que la
reproduction grossiere de la carte du ciel, et que les cieux gouvernenl la terre.

Pour lui, les planetes, les constellations^ les divisions zodiacales, ont a la surface
de la terre des configurations correspondantes sur lesquelles elles exercent, en
se combinant avec le souffie de la nature, une intluence absolue.

Nous avons vu comment la Monade cosmique, le Grand Absolu avait, par
I’inhalation et I’exbalaison de son souffle, cree le mouvemenl, le Grand Principe
male. Cette respiration cxpliqiie, aux yeux des Annamites, tons les phenomenes
de la nature, le magnetisme, la pesanteur et I’atiraction ; c’est par elle que

(I) Yan-vird-ng, eii cliinois Oiien-ouang, e.st le lilre poslhume donne a Si-Pae (123t-tt.3.5
av. .1. par son fits ''I’cli’aiig, due, de Tclieou. Si-Pae esl reconnu comme le veritable fon-
ilateiir de la dynastie des Tclieou. Detrone el emprisonne par le tyran Tcheou-Sin, il occupa les
deux annees de sa detention a combiner nn arrangement nouveau des symboles du l.ivre des
Cbangements (^^). Voij. W.-F M.wriis. — Chinese reader''s manual, p. 177.', 'ocr', 'review', false),
(136, '99', 'https://archive.org/download/lerituelfunerair00dumo/page/n136.jpg', 'RITUEL FUNBRAIRE DES ANNAMITES

99

naissent, croissent, meurent et se transformenl pour renaitre a nouveau les
etres et les vegetaux. C’esl par son action alternativement expansive et contrac-
tile que les cieux restent separes de la terre, que les astres se deplacent, que
les saisons se succedent, que tout enfin dans la nature se produit a son heure
et dans son ordre particulier ; sans cetle respiration, tout redeviendrait chaos
et retournerait au neant.

L’inhalation est le souffle procreateur et vivifiant, elle est I’energie spirituelle
du Principe male ; I’exhalaison est le souffle du declin, de la dissolution des
choses, de la mort des etres. Leur succession reguliere constitue la condition
du renouvellement incessant du monde physique.

Ceci etant admis, on congoit qu’il y ait avantage, pour les etres animes, ase
tenir dans des milieux parcourus par le souffle vivifiant de la nature et, de plus,
en concordance avec Paction bienfaisantedesplanetes, et qu’il soit indispensable,
les morts ayant une influence absolue sur la destinee des vivants, d’etablir les
tombeaux dans ces memes lieux privilegies.

La determination de ces lieux est le role de la geomancie.

Nous avons dit que la terre etait, pour les Annamites, la contre-partie de
la voute celeste, les constellations s’y trouvent done reproduites par les chaines
de montagnes, les nebuleuses par les lacs et les etangs, la voie lactee par la
mer; avec un peu d’imagination il est jusqu’a un certain point facile, a un
geomancien, de trouver dans les reliefs du sol des analogies de forme, mais
il semble qu’il soit un peu plus difficile de determiner le parcours des souffles
vivifiant et destructeur; aussi, les livres de geomancie sont-ils a cet egard tres
circonstancies, sans etre pour cela plus intelligibles (fig. 73).

Le grand mouvement alternatif de la respiration universelle s’exerce, pour
le globe terrestre, par les deux courants contraires dontj’ai parle plus haiit.
C’est une double circulation, a reseau tres developpe, tres ramifie, analogue au
double systeme circulatoire veineux et arteriel du corps humain. Pour leur
donner une forme perceptible, les Chinois ont imagine Pallegorie du Dragon
bleu et du Tigre blanc (1). Les points de plus grande intensite de la circulation,
ou le souffle produit comme des pulsations d’arteres, sont marques a la surface
du sol par une extumescence, une colline ; le courant circulatoire ou respiratoire
est figure par les cours d’eau d’une part, et de I’autre par le reseau cache des
sources souterraines. Le souffle bienfaisant est represente par le Dragon bleu, et
le souffle pernicieux par le Tigre blanc. Le Tigre et le Dragon s’accusent a la
surface du sol par des accidents, des ondulations de terrain, des collines et des
montagnes. Partout ou se trouve un Dragon existe un Tigre, et il faut, pour que
de bonnes conditions geomantiques soient reunies, que le Dragon bleu se trouve
a gauche et le Tigre blanc a droite de I’observateur (fig. 74).

L’emplacement favorable a la construction d’une maison ou a I’edification

(t) Thanh Long ^ bach Ho', 'ocr', 'review', false),
(137, '100', 'https://archive.org/download/lerituelfunerair00dumo/page/n137.jpg', '100

REVUE INDO-CHINOISE

Fig’. ”3. — Fai''-Minilc (I’linc page d''lin livre do geotnancie pour la ilcHcrniiuation des sepiiUuros.', 'ocr', 'review', false),
(138, '101', 'https://archive.org/download/lerituelfunerair00dumo/page/n138.jpg', 'RrrUEL FUNERAIRE DES ANNAMITES

101

d’une tombe devra etre recherche le plus pres possible du tronc du Dragon, la
oil le souffle vital est le plus intense, car il va s’affaiblissant vers I’extremite des
membres, et disparait totalement a la distance de 20 ram (1). Lagueule du
Dragon est I’endroil privilegie par excellence; une sepulture placee dans ces
conditions assure le trone aux descendants du mort.

L’bistoire annamile est remplie de ces exemples, et il n’est pas une dynaslie
de ce pays qui n’ait pretendu devoir son avenement a I’heureux choix d’une
sepulture.

Gependant, la presence du Tigre et du Dragon ne sullit pas entierement pour
determiner la fortune, les honneurs, lalongevite; il faut que le souffle vital,
accumulc pres des organes essentiels, soit heureusement maintenu par des
barrieres de collines, par des courbes gracieuses de cours d’eau et que le site
soit en harmonie avec d’heureuses concordances dans le monde astral. Les
montagnes et les fleuves courant en ligne droite, les torrents rapides, sont de-
sastreux en geomancie car ils permettent la dispersion, sans aucun profit, du
souffle vital.

La vieille cite chinoise de Dai-la oil se trouve aujourd’hui I’hip-

podrome de Ha-noi, semble attester encore par les reliefs de ses terrassements,
le souci que dut avoir son fondateur de se conformer aux prescriptions
geomantiques. II convient d’ajouler que Cao-bien ^ le gouverneur chinois
qui lui donna cette forme etrange, excellait dans les sciences cabalistiques et
qu’il a laisse des oeuvres qui sont, aujourd’hui, considerees comme clas.siques
par les geomanciens de I’Annam.

A cote de ces localites bienfaisantes sillonnees par le souffle vivifiant de la
nature, il en est d’autres pernicieuses oii circule I’influence mortelle du
souffle contraire. Ce sont en general des terrains plats, parsemes de mares sans
communications entre elles, ou bien submersibles, ou bien encore coupes par
un cours d’eau rectiligne. Ces sites, parfois agreables a I’oeil, sont des foyers
d’influences mauvaises et celui quis’y etablirait ou qui y placerait un tombeau
devrait s’attendre, pour lui et pour les siens, a des malheurs terribles, a d’in-
ificibles calamites. Les Chinois et les Annamites n’ont jamais manque de desi-
gner ces lieux maudits chaque fois qu’ils durent accorder, aux diables euro-
peens, une concession territoriale pour I’etablissement d’un camp ou de comp-
loirs de commerce. Telles furent les conditions determinantes de I’emplace-
ment des concessions de Chang-Hai et de Canton, et probablement aus.si celles
de Ha-noi et de Hai-ph6ng.

11 n’est que la boussole quipuisse denoncer la presence du souffle pernicieux,
en indiquant la discordance des influences astrales et le manque d’harmonie des
elements terrestres ; aussi la boussole est-elle le livre canonique du g6omancien.

(1) Le ram est le ly annamite, il equivaut a 360 pas; c’est, disent les indigenes, la distance
approximative a laquelle un buffle ne parait plus avoir que la grosseur d’une chevre.', 'ocr', 'review', false),
(139, '102', 'https://archive.org/download/lerituelfunerair00dumo/page/n139.jpg', '102

REVUE INDO-CHINOISE

Fig. 74. — Disposition geomantique tres favorable dite du Tigre replii sur lui-mime.

(Planche tir^e (Vun manuscrit annamite de giomancie).

Lnrsque lo Dragon enloiire le Tigre et qu’ils se recourhenl ITin vers Tautre, il y a accord parfail eiitre Ja lerre et los
eanx et ies intluences anlagonistcs sont en equilibre.

Les points noirs indiquent remplaccment des nicillcurcs sepultures.', 'ocr', 'review', false),
(140, '103', 'https://archive.org/download/lerituelfunerair00dumo/page/n140.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

103

Laboussole chinoise (1), donl se servent les geomanciens annamites, est une
table circulaire au centre de laquelle se Irouve une aiguille aimantee; dans les
cercles concentriques dessines autour de I’aiguille sont inscrits tons les signes,
toutes les figures represenlant les constellations, les diagrammes et, pour tout
dire, les elements complets de la science divinatoire basee sur la connaissance
des soi-disant lois naturelles que les Chinois appellent Feuug choui et les Anna-
rnites Phong thug, c’est-a-dire le vent et I’eau. Nous empruntons au livre de
Eitel sur le Feung choui, la description suivante Ires delaillee des diflerents
cercles de la boussole chinoise (pi. 7).

(( Si nous commencons par le plus exterieur des cercles inscrits sur lecadran
de la boussole (le nous le voyons divise en vingt-huit parties de dimen-

sions inegales, qui portent chacune le nom d’une des vingt-huit constellations
que la Lune parcourt dans sa course dans I’Ecliptique, avec le nombre de de-
gres occupes par chaque constellation. Ce cercle represente done I’orbite lunai-
re, et on I’emploie non seulement pour determiner les influences en general,
mais encore I’influence que chaque constellation est supposee exercer sur un
point donne. Chaque calendrier chinois donne une serie de vingt-huit tables,
contenant une enumeration minulieuse des affiniles geornanliques attribuees a
chaque constellation; mais il suffit ici de remarquer que quinze d’entre elles
sont indiquees au calendrier comme funestes et Ireize comme heureuses. Ge-
pendant, pour permeltre au geomancien de determiner avec une parfaite certi-
tude les influences lunaires heureuses ou malheureuses de chaque lieu, le
cercle suivant (XVII^) represente de nouveau I’ecliptique, mais divise en
360 degres dont quelques-uns sont indiques heureux^ tandis que dans le
suivant (XVI°) la succession des nombres impairs des 360 degres est indiquee
dans vingt-huit cases, correspondant aux vingt-huit constellations du cercle
XVII ; ce qui permet au geomancien de prononcer, pour chaque pouce du sol
et pour chaque jour^de I’annee, si les Principes males ou femelles I’emportent
en ce point; car les nombres impairs representent les Principes males et les
nombres pairs (laisses en blanc) indiquent les Principes femelles.

(( Le cercle suivant, en avangant vers le centre (XV), est divise en soixante
parties; il a pour but d’expliquer les influences des cinq planetes dans leurs
rapports avec les cinq elements : metal, bois, eau, feu etterre. Ces cinq ter-
mes sont inscrits sur le cercle par series de differentes combinaisons ; tantot
ils se detruisent, tantot ils sont indifferents les uns aux autres, tantot ils se
reproduisent, et ainsi de suite. Chaque element se presente douze fois, mais le
bois occupe une place intermediaire ou il a I’element feu a droite et a gauche,
et occupe deux degres qui correspondent au dixieme et au onzieme degre de
la constellation du Boisseau (six etoiles de I''epaule et de Parc du Sagittaire).

(1) La-ban ou la-kinh HiP ; e’est la grande boussole geomantique. La

boussole que les navigateurs emploient pour s’orienter s’appelle chi nam chdm tilW#.', 'ocr', 'review', false),
(141, '104', 'https://archive.org/download/lerituelfunerair00dumo/page/n141.jpg', ']01

REVUE INDO-CHINOISE

Ki^-. ”5 — (J’nn tc’ii''iK»irc jijijjjivtenaiil par sa cunlig’ni''alion a la planttc Jupitet’ cl a I''clcMicut Bois.
(Planrhc trim innnuscril nniuimite tie (j^omancic^.', 'ocr', 'review', false),
(142, '105', 'https://archive.org/download/lerituelfunerair00dumo/page/n142.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

105

Ainsi le g^braancien peut dire, pour chaque lieu en particiilier, non seule-
inent par quelle planete il est influence, mais encore si les elements terrestres
dominants sont en harmonie avec ceux qui gouvernent les parties avoisinantes
a droite et a gauche ; supposons par exemple que la boussole indique un certain
endroit sous I’influence de Mars; I’element terrestre correspondant est le feu.

« Si, maintenant, la boussole indique le bois a gauche et I’eau a droite, le
presage est tres mauvais parce que I’eau detruit le feu et que le feu delruit
le hois. Mais supposons que la boussole indique Telement terre a gauche du
feu et I’element bois a sa droite, la conjonction sera heureuse, parce que le
bois produit le feu et que le feu produit la terre. Si les elements sont dispo-
ses de fagon a presenter des series inditferentes les uncs aux autres, ne se produi-
santni nese detruisant, ce sera naturellement encore une conjonction favorable.
Le cercle suivant (XIV) est forme de deux lignes concentriques de caracteres,
divisees en soixante parties. La ligne inferieure presente treize combinaisons
differentes des dix troncs celestes, di poses de telle sorte que chaque caractere
represenie a la tois un certain element et un nombre pnir (femelle) on impair
(male). Chacune des treize combinaisons d’elements (ou planetesj commence
par I’element (ou planete) bois (c’est-a-dire Jupiter), et alterne tantot avec le
nombre un (male) tantot avec le nombre deux (femelle). La douzieme combi-
naison, qui commence par I’element (planete) feu (c’est-a-dire Mars) et le
nombre trois (mMe) est la seule exception. Unit de ces treize combinaisons
contiennenl la serie complete des elements (ou planetes), dans I’ordre ou ils se
produiscnt mutuellement (bois, feu, terre, metal, eau). Les cinq autres combi-
naisons contiennent chacune quatre elements (ou planetes), trois de ces
combinaisons montrent ces elements (ou planetes) par couples d’apres I’ordre
de production. Deux combinaisons seulement donnent les elements (ou planetes)
par couples, se produisant dans I’un, se detruisant dans I’autre. La ligne de
caracteres exterieure correspondante est divisee en douze espaces et unit a
chacun des cinq caracteres de la ligne interieure un des douze signes du
Zodiaque repete cinq fois. Par constbjuent, chacune des douze divisions de ce
cercle contient, sur la ligne exterieure, un signe du Zodiaque place en con-
jonction avec cinq ditferents elements (ou planetes) sur la ligne interieure ;
mais I’arrangement et le rapport mutuel des elements (ou planetes) est different
dans chaque signe du Zodiaque.

« Le cercle suivant, en sedirigeant vers le centre (XIll) donne, dans soixante
divisions, quarante-huit caracteres qui correspondent chacun a un symbole
different de ces fameuses soixante-quatre figures de Wen-Wang (1) que j’ai
signalees plus haul, six de ces quarante-huit figures forment un assemblage
de huit figures et sont repetees deux fois en differentes places; six autres, qui
n’appartiennent pas a ce groupe des huit figures, se repetent chacune deux

(1) Orthographe anglaise de Ouen-ouang, en annaniite Vun-vuo-ng ; voir p. 97, note 1.', 'ocr', 'review', false),
(143, '106', 'https://archive.org/download/lerituelfunerair00dumo/page/n143.jpg', 'REVUE IN l)0-CH INCISE

1U()

I''ii;''. 7(i. — I’laii (I’liii lenitoire appnrlenant |ai'' sa conliguralion a la plancte Mat''s et a releiiieiit Fell.
{Planche tir^e d''un mariuscrU armainite de giomancie).', 'ocr', 'review', false),
(144, '107', 'https://archive.org/download/lerituelfunerair00dumo/page/n144.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

107

lois cote a cote. Pour expliquer ces quarante-huit caracteres, le geomancien
se reporte a la table donnee par tons les calendriers, qui indique chacune
de ces figures et marque les jours heureux ou malheureux (a I’usage de la
geomancie).

(( Le cercle qui suit (XII) est divise en virigt-quatre parties, qui se subdivisent
chacune en cinq compartiments. Le second et le quatrieme compartiment de
chacune des vingt-quatre parties renferment un double rang de caracteres inscrits
tout autour. Dans chaque division la ligne interieure donne alternativement
les deux symboles du feu (ping-ting), ce qui signilie aussi les nombres trois
(male) et quatre (femelle), — et les deux symboles du metal (kang-sin) — ou
les nombres sept et huit (femelle) — qui se repetent deux fois dans chaque
division; ils sont ainsi groupes; ping-ting ping-ting, kang-sin kang-sin (1). Dans
la ligne exterieure correspondante, les douze branches terrestres ou signes du
Zodiaque se trouvent,,dans douze divisions, au-dessus des symboles dont nous
venons de parler ; dans chaque division un signe du Zodiaque est repete quatre
fois en caracteres identiques.

(( Ce cercle a pour but d’unir, en rotation, chacun des douze signes du Zodia-
que avec les deux elements feu ou metal ou avec les planetes Mars ou Venus,
de meme que certains nombres males ou femelles.

(( Le cercle suivant (XI) est semblable a celui qui est marque Vlll a partir du
centre, seulement les caracteres inscrits sont disposes de telle sorte que, par
exemple, le symbole qui represente le JNord est, dans un des cercles, a gauche
et dans I’autre a droite de la ligne qui court entre eux vers le Nord ; sur
chacun de ces deux cercles, divises en vingt-quatre compartiments, sont inscrits
par serie I’un et I’antre des douze Troncs (mais on omet les deux Troncs qui
designent la terre), tandis qu’apres chaque serie de cinq de ces caracteres est
intercalee une des quatre ligures prise dans I’ensemble des huit figures) des
cieux, de la terre, des montagnes et du vent.

<( Ce cercle unit done en meme temps les douze points de la boussole chinoise
aux elements bois, feu, metal, et eau, — aux planetes Jupiter, Mars, Venus et
Mercure — et aux quatre principes geomantiques cieux, terre, montagne et
vent.

(( Le cercle suivant (X) donne les divisions mineures de la boussole. 11 se
divise en soixante compartiments oil sont inscrits non-seulement les releve-
ments de la boussole, mais aussi ceux des dix troncs celestes et des quatre
principes geomantiques. II se lit, par exemple, de I’Est au Sud, ainsi qu’il
suit : Est 7 (metal), S (feu), 3 (feu), 7 (metal), 3 (bois), 5 (terre), 5 (terre).
Est S. E. 3/4 E. 7 (metal), 3 (feu), 3 (feu), 7 (metal), vent. 5 (terre), 5 (terre).
Sud S. E. 3/4 E. 7 (metal), 3 (feu), 3 (feu), 6 (metal), feu. 5 (terre), 5 (terre),
Sud.

(1) Ce sont les proiionciations chinoises (jue nous doiinons ici, d''apres notre auteur; res
caracteres se prononcent ditrereuuuent en aunaiuite.', 'ocr', 'review', false),
(145, '108', 'https://archive.org/download/lerituelfunerair00dumo/page/n145.jpg', ']()8

RKVUE IXDO-CHIXOISE

I''i^. "" — I’hin d''liii ll•lTillpil t'' ;i|i|iiii''loii.i]il par sa cdiilipuialinii a la plancle Saluvne el a I eleiiiedt Terre.
{Plauche I''lret d''tin manuscrit annamite de geomam ie).

Kill ieiiiiinpi(''i"i ipic tiiiiti''s les parlies do re plan siiiil roi lili"nes on verin dn prinripc rliinois que la terre esi rarr^e).', 'ocr', 'review', false),
(146, '109', 'https://archive.org/download/lerituelfunerair00dumo/page/n146.jpg', 'RIXnjiL FUNERAIRE DES ANNAMITES

109

Les nombres 7, 3, 5, representent une des fractions de 10, on les subdivisions
de la boussole. Les mots 7 (metal), 3 (feu) par exemple, signifient que les 7/10
de cette subdivision de la boussole sont gouvernes par Telement metal et 3/10
de ce meme espace par I’element feu.

a A ce cercle correspond le suivant (IX) qui a egalement deux rangs con-
centriques de caracteres, en soixante divisions. Ce cercle et ces caracteres
sont absolument semblables au cercle XIV deja deceit, et a un autre qui porte
le n° 5 a partir du centre. 11 n’y a de difference que dans la position des ins-
criptions dans ces trois cercles. Ainsi, par exemple, le premier caractere du
cercle XIV (rang inferieur) est approximalivement I’Est, le premier du cercle V
approximativement I’Est Sud-Est, et le premier du cercle IX est entre les deux.

(( Le suivant (VIII) est absolument identiqueau IX, sauf la position des carac-
teres, et complete ce cercle en rendant plus saillante la ligne suivant laquelle
se meut I’influence de chaque symbole.

« Le suivant (VII) se divise, cornme le VIII et le IX, en vingt-quatre parties
dont chacune represente un des vingt-quatre termes solaires, ou periodes
correspondant aux jours ou le soleil rencontre le premier et le quinzieme de-
grede I’un des signes du Zodiaque, Ce cercle est done un calendrier miniature
et sert a determiner la saison dans laquelle on doit elever uue maison ou
construire une tombe en un lieu dorme. Ces vingt-quatre saisons ne sont
pas seulement sous I’influence du soleil, mais elles dependent aussi des cinq
elements el des cinq planetes ; les deux cercles suivants indiquent I’influence
qu’exercent les Elements et les planetes sur chacune des vingt-quatre sai-
sons de I’annee.

« Le premier (VI) sert a amener, sur chaque saison, un des douze signes
du Zodiaque et deux elements : feu (Mars) et metal (Venus.) Le second
(V) sert a apporter sur les vingt-quatre saisons non-seulement deux, mais
tons les elements et les planMes ainsi que les douze signes du Zodiaque.
Ce cercle est divise en douze parties distinctes, avec un espace blanc entre
chacune; chaque division contient, sur le rang exterieur des caracteres, un
signe du Zodiaque repete cinq fois; sur la partie correspondante de la rangee
interieure sont inscrils cinq differents Troncs celestes. Ces Troncs sont
disposes en douze combinaisons difierentes qui donnent alternativement,
tantot en nombres pairs, tantot en nombres impairs, les divers elements
ou planetes.

« Le cercle suivant (IV) est divise en vingt-quatre parties egales, dans
lesquelles sont inscrits.

1“ Les douze signes du Zodiaque, les nombres impairs marques en rouge,
cornme particulierement heureux, soit ; le Belier, les Gemeaux (qui repre-
sentent le Tigre blanc), le Lion, (qui represente le Dragon d’argent) les
Balances ; le Sagittaire et le Verseau.

2° Huit des dix Troncs celestes, soit deux caracteres pour I’element eau,
deux pour le bois, deux pour le feu et deux pour le metal ;', 'ocr', 'review', false),
(147, '110', 'https://archive.org/download/lerituelfunerair00dumo/page/n147.jpg', '1

110

REVUE INDO-CHINOISE

Fiir. ”X. — Phiii il''iMi lerritoirc appiirlcnaiil par sa configuration a I’elcment Mital cl a la planolo Vimis.
(Planche tiree d''un inanuscrit annamite tie gdmnancie).', 'ocr', 'review', false),
(148, '111', 'https://archive.org/download/lerituelfunerair00dumo/page/n148.jpg', 'RITUEL FUNBRAIRE DBS ANNAMITES

111

3“ Quatre symboles apparlenant aux hull figures, soil : cieux (en rouge)^
terre (en rouge), vent et eau. Ge cercle est conforme aux cercles VllI et XI,
et leur identile est encore plus apparenle par I’egalite de largeur, d’espace et
de dimension des caracteres. La seule difference consiste dans la position des
caracteres qui indiquent d’une fagon plus nelte la ligne exacte suivant la-
quelle procede I’intluence de chaque symbole.

(( Le suivant (III) unit, aux douze signes du Zodiaque, les neuf etoiles du
Boisseau septentrional dont nous avons deja parle. Ici elles sont disposees dans
vingt-quatre compartiments ; funeappelee le Brisant de la phalange, se repre-
sente trois fois ; trois autres nommees VEtoile lilteraire, I’Etoile militaire et
VEtoile de purete, reviennentchacune quatre fois : trois autres appelees le Loup-
Avare, les Appointernents officiels et la Porte large, reviennent chacune deux
fois ; les deux autres, le Domestique de gauche et le Domestique de droite se
presentent chacune une fois. Le cercle suivant (II) donne, dans vingt-quatre
compartiments dont un reste hlanc, alternativement : 1° les figures des Gieux, de
la terre, des montagneset du vent: 2“ huitTroncs celestes par couples, le carac-
tere de chacun se rapportant a un nomhre, une planete ou un element different.
Void dans quel ordre ils se suivent : 1 vent. — 2, nomhre deux, hois et nomhre
3, feu. — 3, vent. — 4, la terre. — 5, nomhre quatre, feu et nomhre sept,
metal. — 6 terre. — 7 cieux. — 8 nomhre huit metal et nomhre neuf eau,
9, cieux. — 10, montagnes. — 11, nomhre dix, eau et nomhre un, hois. — 12
montagnes. II faut remarquer que les quatre couples des elements (planetes) ici
indiques sont disposes de telle sorte, que chaque couple contient un nomhre
pair (femelle) et un impair (male), et que les elements (planetes), auxquels ils
se rapportent, s’accordent suivant I’ordre de production.

« Le premier cercle, le plus pres du centre, donne dans huit compartiments
les noms des huits signes du Zodiaque : le Lion, les Gemeaux, le Sagittaii’e,
le Gapricorne, les Poissons, le Gancer, la Vierge et les Balances.

(( Uuand on consulte la boussole pour un point fixe, ce n’est pas seulement un
des dix-huit cercles mais bien tons les cercles qui contribuent, pour une certaine
part, a la determination des aspects heureux ou malheureux du lieu en question.
II en resulte done que pour chaque endroit particulier on pent compter une
quantile de conjonctions embarrassantes, ce qui fait croire a ceux qui ne sont
point inities, que cette boussole est un mysterieux compose de science surna-
turelle. Et je crois que nous devons reconnaitre que e’est en effet une invention
habile, qui tire tout le parti possible d’une science astronomique tres rudi-
mentaire ; car elle comprend dans une disposition claire tons les differents
principes de la science physique des Ghinois, les Principes male et femelle, les
huit figures, les soixante-huit figures, I’orbite solaire, I’Ecliptique lunaire, les
trois-cent-soixante degres de longitude, les jours de I’annee, les cinq planetes,
les cinq elements, les vingt-huit constellations, les douze signes du Zodiaque,
les neufs etoiles du Boisseau, les vingt-quatre saisons et les douze points de la
boussole.', 'ocr', 'review', false),
(149, '112', 'https://archive.org/download/lerituelfunerair00dumo/page/n149.jpg', '112

RKVUE INDU-CIIINOISE

k

I''ig, "''.I. — I''lnii d''lin toiriloiic a|ipai''lenant, par sa coiiligiiration, a la plani''te Saturne el a rulcincnt Enn
(Planclie tirde d’un manuscrli aminmilc tie gdomancie).', 'ocr', 'review', false),
(150, '113', 'https://archive.org/download/lerituelfunerair00dumo/page/n150.jpg', 'RITUEL PUNERAIRE DES ANNAMITES

113

« Le vulgaire connait les noms de tons ces termes, mais n’en comprenant
pas le sens, il considere ces termes memes avec une certaine crainte res-
peclueuse et suppose qu’ils exercent quelque mysteriense influence magique.
Le geomancien, prenant avantage de la croyance populaire, arrive tenant
en main la boussole a laquelle le Ghinois ne comprend pas grand’chose.
II prononce son jugement sur chaque endroit donne dans un jargon savant pro-
pre a la mystification, et ses paroles apocalyptiques sont regues avec une terreur
myslerieuse, meme la ou on n’a pas grande confiance dans son systeme. Le
geomancien lui-meme sait fort bien que toutes ses predictions ne sont que des
conjectures fondees sur I’experience qu’il a acquise dans le cours de la prati-
que ; mais il sait aussi que quelquefois ses propheties se realisent a cause
meme de la terreur qu’elles inspirent, et bien que ses predictions soient sou-
vent contredites par les evenements, il se rassurera pourtant en songeant qu’a-
pres tout sa boussole, si elle ne fait pas couler Targent dans la bourse de ceux
qui I’emploient, I’amene au moins dans sa poche a lui. » (1)

Lorsque, a I’aide de la boussole, le geomancien a determine les positions
respectives du Tigre et du Dragon ; qu’il a, selon les conjunctions des astres et
des elements, formule le sens general du pronostic a etablir pour les conse-
quences futures de la construction d’une maison ou de I’etablissement d’une
sepulture, il lui appartient encore de specifier plus particulierement, par
I’examen des accidents du sol, les details de sa prediction et d’en designer
individuellement les beneficiaires.

Par exemple, s’il s’agit d’une sepulture, un terrain en forme d’arc dont les
pointes sont tournees a gauche sera favorable au fils aine de la personne inhu-
noee, tandis que les pointes tournees a droite avantageront de preference les
cadets.

Un terrain en forme de pince de crabe a la meilleure influence sur I’avenir
des petits-enfants.

Une petite colline en forme de sceptre, a gauche de la sepulture, procure
au fils aine le litre de censeur. Un banc de sable devant le tombeau deter-
mine, chez tons les descendants du mort, la vocation litteraire; il en est de
meme d’un pli de terrain en forme de ceinture.

Un ressaut de terrain figurant un siege, en avant de la sepulture, promet le
raadarinat civil au fils aine. Une petite extumescence du sol en forme de crois-
sant, a droite du tombeau : succes lilteraires. S’il existe une extumescence
semblable de chaque cote du tombeau, le pronostic profitera a la fille ainee,
elle epousera un roi. Une colline a sommets multiples est favorable a la des-
cendance collaterale ; un tumulus a trois terrasses enrichera les freres du mort ;

(.1) Feng-Shoui ou Principes de Science Naturelle en Chine, par Ernest .1. Eitel, M. A. pli.
d. of the I.ondon missionary Society, traduit de I’anglais par M. de Milloue, Conservateur du
Musee Guimet. Annates du Musee Guimet, Tome fer.

Rituel funeraire

8.', 'ocr', 'review', false),
(151, '114', 'https://archive.org/download/lerituelfunerair00dumo/page/n151.jpg', '114

REVUE INDO-CHINOISE

I''ig-. 80. — Fac-sitnile d’line page de la Geoniancie de Cao-bicn monlraiit I’eni''lievetrenient du Tigre et du Dragon,
et le parcoiirs du Soiiflle Vital poiii'' le territoire du lac Occidental (aujourd’hui Grand-Lac de Hanoi), du huyen de
Tii’-liem, lequel appartcuait, au IX" sieclc, au dao de So’niay.

Les tiois soiniuets du Ha-vi figurent ii Thorizon.', 'ocr', 'review', false),
(152, '115', 'https://archive.org/download/lerituelfunerair00dumo/page/n152.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

115

si les terrasses sontpeu elevees et figurent des gradins, lepronostic sera singu-
lierement modifie, car elles seront I’indice de la determination de la vie re-
iigieuse el la promesse de la sanctification du fils aine.

Un pic abrupt et boise ofTrant la silhouette d’un etendard deploye determinera
au contraire la vocation militaire. Parmi les configurations qu’il convient d’eviter,
il faut signaler le terrain en forme de mains croisees^ qui amenerait la mort du
fils aine et le massacre des petits-enfants, et le banc de sable entourant la sepul-
ture, qui serait une source de perpetuelles discordes entre tons les membres de
la famille.

En general, les formes suivantes assurent la richesse et les honneurs ; une
montagne a cinq sommets^ un bonnet de lettre^ le double sourcil, le toit de
pagode^ le chapeau de bambou^ le rideau^ le cheval, I’bomme assis et I’homme
prosterne. Un terrain legerement ondule est toujours d’un excellent augure
pour les filles.

Dans leur position relative etleur configuration a la surface du sol, le Tigre et
le Dragon doivenU pour reunir toutes les heureuses conditions^ affecter la forme
d’un fer a cheval dont les extremites^ en dedans, tendent a se rapprocher I’une
et I’autre. Dans ces conditions, I’emplacement le plus favorable est situe a
I’endroit oii les courbes, se separant, s’arrondissent I’une a droite I’autre a
gauche.

Nous avons parle de I’influence des cieux sur la terre, et de la concordance
des relatifs de notre planete avec les constellations. — Le premier en impor-
tance des corps celestes est le soleil, il est I’aiguille de cet immense cadran de
I’horloge du temps dont les signes du Zodiaque sont les heures. Les Annamites
se servent du calendrier des Ghinois. Comme eux ils partagent I’Ecliptique en
douze parties egales dont chacune porte le nom d’un animal. Void la nomen-
clature des divisions de I''Ecliptique chinoise.

Ti qui appartient au Rat

(Thir

correspond

a notre Belier ;

Su-u S

—

Bceuf

(Ngiru

A) -

au Taureau ;

Dan ^

—

Tigre

(Ho

E) -

aux Gemeaux ;

Mao ^|J

—

Lievre

(Tho

M) -

au Cancer ;

Thin M

—

Dragon

(Long

BE) —

au Lion ;

Ti a

—

Serpent (Sa

tk) -

a la Vierge ;

Ngo ^

—

Cheval

(Ma

.®) -

aux Balances ;

Vi ^

—

Bdier

(Du''O’ng

m -

au Scorpion ;

Than ^

—

Singe

(Hau

M) -

au Sagittaire ;

Dau g

—

Coq

(Ke

—

au Capricorne

Tuat

—

Chien

(Khuyen X) —

au Verseau ;

Hg-i ^

—

Sanglier (Chu-

m -

aux Poissons.', 'ocr', 'review', false),
(153, '116', 'https://archive.org/download/lerituelfunerair00dumo/page/n153.jpg', '116

REVUE INDO-CHINOISE

Les observations astronomiques du Chinois Tcheou kong (!)_, faites onze siecles
avant notre ere^ sont les premieres qui nous soient parvenues sur I’obliquite de
TEcliplique ; mais ce pere de I’astronomie chinoise, s’il les avail entrevues^ n’a
pas determine les lois de la precession des equinoxes^ aussi les Chinois
d’aujourd’hiii sont-ils tres embarrasses de la discordance qu’ils constatent entre
les asterismes actuels et les signes de leur Zodiaque. 11s ne peuvent comprendre
comment les asterismes ayant, il y a Irois mille ans^ concorde avec les divisions
zodiacales, ils se trouvent aujourd’hui deplaces an point que le signe du Cancer
est dans la constellation des Gemeaux^ et celui du Lion dans la constellation du
Cancer. Respectueux de I’antiquite et ennemis de toute innovation, ils
se gardent bien de rectifier ; ils imitent le voyageur qui, suivant une parallele,
negligerait de regler son chronometre sur le soleil et conserverait I’heure de
son point de depart. Leur montre retarde et les relations du Zodiaque, qu’ils
ont conservees, marquent non pas I’etat acluel du ciel mais celui d’il y a trois
mille ans.

Les vingt-huit constellations parcourues par I’orbite lunaire sontdivisees en
quatre groupes de chacun sept constellations ;

Le groupe du Nord est, nous I’avons vu d’autre part, gouvernepar le Sombre
Guerrier, ou Guerrier Noir. Le groupe du Sud est gouverne par le Moineau
Rouge, celui de I’Est par le Dragon Bleu et celui de I’Ouest par le Tigre Blanc.
Outre ces constellations il y a encore I’Ourse du Nord, I’Ourse du Sud et les
cinq grandes planetes qui, avec le Soleil et la Lune constituent les sept lumie-
res du nwnde. L’influence occulle de ces planetes est Ires considerable;
.Mercure regne au Nord, cette planete represente I’Hiver et ia sagesse; Mars, au
Sud, preside a I’Ete et personnifie I’abondance; Jupiter al''Estregle le Prin-
temps et represente la bienveillance; Venus a I’Ouest personnifie I’Automne et
la bienseance. Saturne se tient au milieu du ciel, gouvernant le milieu de
Lannee et representant la fidelite.

Les agents par lesquels les cinq planetes exercent leur action sur la terre et
sur les etres vivants sont les cinq essences primordiales ou causes crealrices des
substances terrestres, c’est a dire le bois, qui est fagent de Jupiter, le feu qui
est celui de Mars, la terre qui est celui de Saturne, le metal qui est celui de
Venus et Veau qui est celui de Mercure.

Selon les conjonctions, ces elements se produisenl ou se delruisent les uns
par les aulres; le bois produit le feu, le feu produil la terre, la terre produit le

(1) Tclieou-kong : le due de Tcheou, fils de Si-Pae ou Ouen-ouang (voy. p. 97

note 1) iiiourut en 1105 av. J.-C. G’est a lui qu’on atlribue I’invention de la boussole, et du
charriot qui indique le Sud lequel aui''ait permis aux ainbassadeurs annamites

envoyes Pan 1110 avant notre ere, a la Cour de Chine, de revenir sans autre guide dans leur
pays.

Voy. SciiLCEGEL. Uranograpliie cliinnixe : \Y.-F. Mayers. Chinese readers manual p. 21 ;
Legge, Slinn-hing, part II, p. 5.i5.', 'ocr', 'review', false),
(154, '117', 'https://archive.org/download/lerituelfunerair00dumo/page/n154.jpg', 'RITUEL PUNERAIRE DES ANNAMITES

117

metal; le metal prodiiit I’eau, I’eau produit le bois. D’autre part, le metal de-
Iruit la terre, la terre detruit I’eau, Teau detruit le feu, le feu detruit le metal.

De plus ces cinq elements sent en accordance avec les cinq Bonheurs qui
sont : la richesse, la longevite, la tranquillite, I’amour de la vertu et la bonne
mort. — Avec les cinq Relations Sociales : entre sujet et prince, fils et pere,
epoux et epouse, I''reres, amis. — Avec les cinq influences atmospheriques : la
pluie, le beau temps, la chaleur, le froid, le vent. — Avec les cinq couleurs;
le noir, le rouge, le bleu, le blanc, le jaune. — Avec les cinq visceres : le cceur,
le foie, les poumons, I’estomac et les reins. — Avec les cinq matieres cons-
litutives du corps humain : la peau, les veines^ le sang, les os, les muscles. —
Avec les cinq saveurs : le sale, I’amer, I’acide, I’acre et le doux.

Par ces agents el leurs relatifs, les cinq planeles gouvernenl done la nature
et donnent I’explication dii mystere de la vie. Chaque individu, par la date de
sa naissance, appartient a Tune des cinq planetes, et est soumis a la double
influence qu’elie exerce par elle-rneme et par ses elements correspondants sur
la terre. Lorsqu’il s’agit de construire une maison, le geomancien doit tenir
le plus grand compte de ces donnees qui varient pour chacun, sous peine de
provoquer les plus graves desordres. Void quelques unes des prescriptions a
suivre dans cetle circonstance.

Celui qui est ne sous I’influence de Jupiter (bois) doit donner a sa maison -9
ou 41 thicox de longueur et 15 de largeur, et a la travee du milieu 7 thircrc 1/2
de la.^geur; de plus, il creusera une mare du cote de I’Est et commencera les
travaux le jour man.

Celui qui appartient a Saturne (eau) ne peut donner que 25 tlurac de lon-
gueur a sa maison, et 7 Ihiro’c 2 tac de largeur; il creusera une mare du cole
du Nord et commencera egalement les travaux le jour Man.

Celui qui appartient a Mars (feuj, creusera une mare au Sud de sa mai.son,
qu’il commencera a construire \e pur khai, eta laquelle il donnera 25 thirffc
^e longueur et G thiro’C 7 lac de largeur.

Ceux qui appartiennent a Saturne et a Venus (terre et mdal) creuseront
line mare, le premier a I’Ouest, le second devanl la porte de la maison. 11s
commenceront I’un et I’autre les travaux de construction de I’babitalion le
jour kliai, et donneront a celle-ci 28 ou 41 Ihircrc de longueur et 7 thuAc 2
lac de largeur.

D’une maniere generate et quelque soil I’influence a laquelle Thomme
reste soumis par sa naissance, il devra toujours eviter de construire des maisons.

1° Pendant les annees dan, ngo, tudt, les 5eet 9® mois, et vers les cotes
de la boussole marques nhdm, binh, qui, dinh.

2“ Pendant les annees than, ti, thin, les 3®, 7® et 11® mois; en evitant les
memes points d’orientation que ci-dessus.

4® Pendant les annees hgri, miii, les 2®, 6® et 10® mois, en evitant les orien-
tations gidp, canh, dt, tan.', 'ocr', 'review', false),
(155, '118', 'https://archive.org/download/lerituelfunerair00dumo/page/n155.jpg', '118

REVUE INDO-CHINOISE

5° Pendant les annees li, su-u, mui, ddu, les4% 8® et 12“ mois, et en evitant
les memes points d’orientation que ci-dessus.

La vie humaine, evaluee comme duree a 60 ans, est divisee en trois periodes
de chacune 20 ans qu’on appelle, la premiere Thwg-ng-nguyen, la seconde
Trung- nguyen, la troisieme Hg-nguyen (i).

Si Ton conslruit une maison pendant la premiere periode de sa vie, il faut
commencer les travaux les jours gidp-tudt, canh-ti et binh-ngo du 8e mois
de I’annee.

Pendant la seconde periode, on choisira les jours mgu-ti et qui-ho-i du
9® mois et pendant la troisieme les jours qui-vi et tdn-dgu du 10® mois.

En toute circonstance il conviendra d’eviter qu’il se rencontre, dans I’axe
de chacun des quatre angles de la maison et dans un rayon de cinquante pas,
une mare ou bien une depression de terrain.

Les voies de communication, rivieres et sentiers en ligne droite ont, nous
I’avons vu plus haul, la plus pernicieuse influence en geomancie ; celui qui
construirait sa demeure de telle sorle que la porte d’entree lit face a un
chemin ou sentier en ligne droite, devrait s’attendre a voir tons ses enfants
mourir et sa femme frappee de sterilite.

Si I’on ne pent eviter de s’etablir aupres d’une route rectiligne, on cons-
truira sa maison a droite de cette route et on la placera obliquement.

Les sentiers des jardins ou des rizieres qui donnent acces dans les mai-
sons, ne doivent jamais y atteindre en ligne droite et de face ; les petites
digues des rizieres presenteront des traces irreguliers et tourmentes, des li-
gnes brisees revenant sur elles-memes ou se dirigeant vers les divers points
de Phorizon, tan lot par des courbes gracicuses, tantot par des angles droits.
Avant d’atteindre la maison, le sentier doit s’eloigner de la porte principale
et, par des detours rappelant les ondulations du dragon, aboutir sur Pun des
cotes ou en arriere de Phabitation. Si le sentier est en terrain sec, il convien-
dra de le border de chaque cote d’une haie de bambous ou d’arbustes, et de
le couper de place en place au moyen de bales ou de portes.

Toute habitation nouvelle est, pendant une annee, hantee par le demon de
la maladie dont la mauvaise influence ne demande qu’a s’exercer sur les habi-
tants. On ne pent s’y soustraire qu’en lui offrant le tribut d’un culte de chaque
jour, mais il faut que les olfrandes de fruits et d’encens soient faites a Pendroit
meme ou se tient Pesprit; or, cet endroit varie incessamment ; if est done indis-
pensable de savoir jour par jour ou se trouve exactement ce demon des maisons
neuves ; les geomanciens nous renseignent a cet egard :

Le le>'' jour du mois, il se tient au milieu de la piece principale.

Le 2e jour, dans le mur du cote Est.

Le 3“ jour, devant la porte principale.

± 7C, 4* 7U> T 7C', 'ocr', 'review', false),
(156, '119', 'https://archive.org/download/lerituelfunerair00dumo/page/n156.jpg', 'RITUBL FUNERAIRB DES ANNAMITES

119

Le jour, a I’interieur de la seconde porte.

Le 5e jour, dans la chambre du domestique.

Le 06 jour, dans le mur du cote Sud.

Le 7e -jour, dans le mur du cote Quest.

Le 8e jour, dans la cloison centrale.

Le 9e jour^ dans la chambre du domestique.

Le iO''^ jour, a Tentree dujardin.

Le 11® jour, dans le mur du cote Est.

Le 12® jour, au milieu de la piece principale.

Le 13° jour, au meme endroit que la veille.

Le 14® jour, au Sud de la maison, sur le bord du sentier.

Le 15® jour, devantla porte de derriere.

Le 16® jour, dans la cuisine.

Le 17® jour, sur le lit.

Le 18® jour, au milieu de la piece principale.

Le 19® jour, dans la cuisine.

Le 20® jour, dans la chambre du domestique.

Le 21® jour, dans la cuisine.

Le 22® jour, sur le seuil de la porte principale.

Le 23® jour^ au milieu de la cour.

Le 24® jour, dans le mur du cote Est.

Le 25® jour, sur le seuil de la porte de derriere.

Le 26® jour, derriere les latrines de la maison.

Le 27® jour, sur le lit.

Le 28® jour, dans le puits.

Le 29® jour, au milieu de la piece principale.

Le 30° jour, sur le lit.

Ces dillierentes parties de la maison devront etre, pendant que le mauvais es-
prit les occupe, tenues avec le plus grand soin, neltoyees et assainies ; une
petite table y sera dressee sur laquelle on deposera des offrandes et on bridera
de I’encens.

D’autres indications sont donnees pour eclairer le proprietaire sur la bonne
ou la mauvaise influence des diflerentes particularites naturelles qui accompa-
gnent et modifient les sites reconnus avantageux par le geomancien. Une source,
a I’Est de la maison, estde bon augure pour la fdle, qui fera un bon manage,
de mauvais augure pour le fds, qui vivra dans la pauvrete. Un monticule a
I’Est est egalement de bon augure pour la fdle, mais le brillant manage qu’elle
fera la contraindra de vivre a I’etr anger avec son mari.

Une eau courante, a droite et a gauche de la maison, donne la richesse ;
mais si elle coupe en droite ligne I’horizon en face de I’habitation, elle provo-
que la sterilite de la mere de famille et le malheur des enfants.

Un terrain inegal, a droite et a gauche, determine I’eclosion de la lepre ; un', 'ocr', 'review', false),
(157, '120', 'https://archive.org/download/lerituelfunerair00dumo/page/n157.jpg', 'REVUE IXDO-CHINOISE

1:;!0

terrain parfaitement uni esl du plus heureux augure, mais il doit etre de peu
d’etendue : si I’artere vehicule du souffle vivifiant passe derriere la maison, la
discorde separera le pere de ses enfants; si elle se manifeste a droite, elletuera
la filleainee; a gauche elle tuera le fils aine ; il faut qu’elle passe devant la porte
principale.

Si la maison on la sepulture est dominee de tous cotes par des collines, la
inaladie deciniera lafamille et le pere sera revoque de son emploi. Si les hau-
teurs sont coupees par des gorges ou des vallees, la maladie n’atteindra que les
animaux domestiques. Un tumulus ou une petite colline derriere la maison
est un presage heureux, dont la nature est determinee par la forme apparente
du mouvement de terrain; si le tumulus est ondule comme un dragon, c’estla
richesse et la longevite ; s’il a la forme d’un tigre, il procurera des honneurs mais
il determinera une mort prematuree; s’il ressemble a un etendard developpe,
il assurera des grades militaires aux enfants; enfm il leur donnera des situations
dans I’ordre civil s’il affecte la forme d’une table ou d’un bonnet de lettre.

Les rochers isoles, abrupts et denudes, sont I’indication de I’influence la plus
pernicieuse, mais cette influence change de nature et devient excellente si les
rochers sont reconverts de vegetation. Il est done possible d’ameliorer les mau-
vaises conditions d’un lieu en y plantant des arbres^ de meme qu’il est facile,
par le deboisement, d’en detruire la bonne influence.

Le tombeau du fondateur de la premiere dynastie annamite, I’empereur
Efinh Thien-hoang, qui vivait au x® siecle, est, nous I’avons dit, situe an sommet
d’un enorme rocher calcaire dont la falaise se dresse, escarpee de tous cotes,
au milieu de laplaine de Tru-ang-yen, sur I’emplacement de la capitale disparue.

Dans toutes les fissures, dans toutes les anfractuosites de ce rocher s’ac-
crochent des plantes et des arbres ; le sommet est reconvert d’une vegetation
desordonnee au milieu de laquelle il est interdit de porter la hache. Il en est
de meme de la sepulture des rois de la dynastie des Ly, xU-xiir siecle ; I’em-
placement exact du tombeau de chacun des huit rois de cette dynastie est reste
secret, afm sans doute de soustraire leurs restes mortels a des profanations
politiques ; mais on sait qu’ils se trouvent dans la foret de Dinh-bang, aupres
du phu de Tif-so’n, non loin de Bac-ninh ; depuis cinq cents ans, cette foret
funeraire et sacree est placee sous la protection des lois et il est interdit, sous
des peines severes, d’y tenter la moindre exploitation.

L’arlicle 14:2 du code annamite dit formellement : « Il n’est pas per mis de
recueillir du hois de chauffage, de labourer ou de cultiver, ni defaire paitre les
bceufs, moutons, et aatres animaux domestiques sur les tombeaux des empereurs
et des rois des dynasties de I’antiquite, ainsiquesur les tombes des anciens saints,
des anciens sages, des sujets fideles et des lettres distingues ; ceux qui auront
contrevenu a ces dispositions seront punis de quatre-vingts coups de tewang » (1).

( I ) Voir a I’appendice les dispositions du code annamite relatives aux sepultures.', 'ocr', 'review', false),
(158, '121', 'https://archive.org/download/lerituelfunerair00dumo/page/n158.jpg', 'RITUEL FUNERAIRB DES ANNAMITES

1:21

II existait, dans la vieille ville officielle des rois de la dynastie des Le, a Ha-noi,
c’est-a-dire dans I’ancienne citadelle, une serie de tumulus qui paraissaient
avoir ele eleves dans I’intention d’ameliorer les influences geornanliques de la
contree ; on les appelait Nung-so''n, Tam-so‘u, Khan-so*!!, Thai-hoa. 1! n’esl pas
de poeme annamite, pas d’inscription comineinoralive ou votive qui ne celebre
les merveilleuses conditions geornanliques de lla-noi, dues particulierement a la
bienheureuse influence de Nung-so*n et du NhT-ha. Le tumulus de Nung ou
Nung-scrn supportait, sous la dynastie des Ly, le palais imperial; il fut en partu.''
tronquc par les rois de la dynastie suivanle qui y construisirent le temple du Ciel.
Plus tard, on y eleva la salle du trone des rois Le; un escalier donl les rampes
monolithes representent des dragons enormes est tout ce qui en reste aujour-
d’hui. La salle d’armes de la citadelle de Ha-noi est construite sur Nung-so’n.
Le Nhi-ha ^ M, est le nom de la partie sinueuse du fleuve Rouge en face
de Ha-noi, il signifie /leuve boucle d’oreille et c’est sa double courbure qui
constitue, pour la ville, un element important de bonne influence. Tam-so-n,
pres de la porte Nord de la citadelle, existe encore en partie; il avait encore,
il y a quinze ans, la forme d’une longue terrasse terminee a une extremite par
une partie plus elevee en forme de coupole; ce tumulus aurait appartenu a la
fois, en vertu de sa double forme, aux elements eaii et feu (planetes Mercure
et Salurne). Nous avons vu que la planete Saturne avail pour atiribut la fidelite;
Hoang-dieu, le gouverneur de Ha-noi qui laissa malgre lui tomber la ville aux
mains des Frangais, no I’ignorait pas puisque, ne voulant pas survivre a son
malheur, il se pendit aux branches d’un arbre sur ie versant du Tam-som,
offrant ainsi le sacrifice de sa propre vie sur le tumulus de la fidelite. Un
temple fut eleve, aupres de Ha-noi, a ce martyr du patriolisme el a trois autres
heros annamites ; nous en avons parle dans un travail relatif a I’evehmerisme
annamite. Ce temple est construit sur un tumulus donl la forme appartient
a la planete i^aturne, et il se nomme le Temple de ceux qui out brule de fiddite
(Trung-liet-mieu

La partie du tumulus de Tam-scrn qui se terminait en forme de coupole
appartenait a la planete Mercure et se rapportait au Nord. 11 formait, avec
Saturne, une heureuse conjonction (terre et eau), et touchait a la porte Nord
de la ville, non loin du temple du Guerrier noir (le Grand Bouddha) qui gou-
verne les sept constellations du Nord du monde et a pour attributs les sept
etoiles de I’Ourse du Nord. Khan-so''n, situe derriere I’ancien hopital et dont
il ne reste plus qu’un vestige, etait encore en 1890 un haul tumulus a sommet
arrondi et boise; il appartenait en consequence a la planete Venus et a I’Mement
metal qui regit I’Ouest. 11 est en effet situe a I’Ouest de I’ancien palais des
rois Le.

La construction de la premiere caserne fit disparaitre, en 1885, la legere
eminence en forme de cone tronque qui representait Jupiter et I’Mement bois,
et gouvernait la region de I’Est. Pour completer la configuration generale des', 'ocr', 'review', false),
(159, '122', 'https://archive.org/download/lerituelfunerair00dumo/page/n159.jpg', '122

REVUE INDO-CHINOISE

influences geomantiques de I’ancienne ville royale de Ha-noi, un tumulus en
forme de pyramide a gradins, recouvert de maponnerie et surmonte d’une
haute tour (mirador de la citadelle), se trouve au Sud du palais; il aurait done
represente la planete Mars et I’element feu, qui gouvernent le Sud ; e’est au
sommet de cette tour que llottait autrefois I’etendard dynastique de la famille Le.

Tons les tumulus dont nous venons de parler sont artiliciels, et, si Ton admet-
tait noire hypothese, ils auraient ete edifies dans leur forme et a leur place
d’apres les donnees des livres geomantiques, alin de modifier et de regulariser
les intluences naturelles du sol sur lequel etait construite la ville des rois de
I’Annam. II est permis a fhomine, disent les geomanciens, d’ameliorer la confi-
guration d’un lieu quelconque et d’en corriger les elements dans le sens le plus
favorable. C’est ce qui nous expliquerait I’etrangete de certaines dispositions
dans le plan des palais et des villes des pays de civilisation chinoise.

« 11 suflit en general, pour la construction d’une ville, d’en determiner I’em-
placement par I’examen des grandes lignes d’intluences ; c’est ce qui eut lieu
pour Canton, qui occupe le point central de deux cliaines de collines qui s’arron-
dissent de chaque cote en forme de fer a cheval ; mais dans les plaines uniformes
oil la monotonie du sol ne permet pas de determiner les caracteres geomantiques
necessaires, il appartient a la science humaine de parfaire la nature et d’aider
les cieux dans I’accomplissement de leurs intentions de justice » (I).

Le livre de geomancie du general chinois Cao-bien qui fut, au ixe siecle,
gouverneur puis roi de I’Annam, donne la clef des etranges dispositions, incom-
prehensibles sans ses explications, des terrassement de ffai-la, I’antique rempart
de la domination chinoise au Tonkin.

Le roi geomancien Cao-bien fut aide dans son oeuvre par un collaborateur
nomme Hoang-phuc. Dans le livre qu’ils ont consacre a I’elude geomantique
du Tonkin et dont de rares copies manuscrites se sont perpetuees jusqu’a ce
jour, ils donnent, en vue de la determination d’heureuses sepultures, les plans
de 1G2 localites dans lesquelles le double courant du souffle terrestre est en
beureuse conjonction avec les influences astrales.

11 y en a 15 dans la province d i So^n-iay; 66 dans celle de Bac-ninh; 31 dans
cedes de Ha-noi et Nam-dinh ; 45 dans celle de Hai-du’o*ng et une seule dans
chacune des provinces de Thai-nguyen et de Quang-yen.

Toulesces localites viennent se ranger, d’apres leur configuration respective,
sous I’influencer de chacune des cinq planetes. On retrouve, dans le plan du ter-
ritoire de Dai-la, les lignes et failure generale du tvpe geomantique appartenant
a I’etoile du metal ou Venus (fig. 81V

Or, on lit dans les Annales ann imites (Dai viet sir ky) : cc La 7® annee de
Ham-thong (867 de notre ere) Cao-bien con^truisit, en dehors de i’oppidum
de Ti mo-ng-ba-nghi, une ville qu’il appela la Ville d’or (kim-thanh) ». En langue

(1) Eitel, op. cit.', 'ocr', 'review', false),
(160, '123', 'https://archive.org/download/lerituelfunerair00dumo/page/n160.jpg', 'RITUEL FUNBRAIRE DBS ANNAMITBS

123

et ecriture chinoises, les mots metal et or sont exprimes par le meme caractere
kim, probablement parceque Tor est considere par les Chinois comme le metal

par excellence. Lorsque, recher-
chant i’emplacement de Bai-la,
nous reconnumes les relranche-
menis etranges et tourmentes
dont nous avons parle deja, nous
pratiquames quelques fouilles
dans la couche superficielle
d’humus qui recouvre les lumu-
lus et qui est remplie de debris
de polerie, nous mimes au jour
des luiles vernissees, de forme
chinoise, dont un certain nom-
bre etaient emaillees d’un jaune
magnifique. Le jaune dans tons
les pays chinois est la couleur
imperiale; les edifices imperiaux
a Peking sont converts de luiles
jaunes vernissees, et I’on appelle
la ville imperiale la ville jaune.
Nous etions done assez fonde a traduire, comme nous le fimes alors, Kim-
thanh par ville d’or ou ville doree, et nous crumes, pendant longtemps, que
Cao-bien avait ainsi nomme la ville a cause des toitures de ses monuments,
qui brillaient sous le soleil comme un reveternent d’or. L’eiude du livre du
meme Cao-bien nous detrompa par la suite, et la pensee nous vint que Bai-la
avail pu i;ecevoir de son fondaleur une forme hieratique voulue, la forme
geomantique consacree a Pelemeiit metal, et que la ville royale avail proba-
blement ete placee sous I’heureuse influence de la planete Venus. Nous ne
donnons cette opinion que comme une simple hypolhese, mais en faisant
remarquer qu''elle prend une certaine force dans ce fait, que Cao-bien etait
persuade de I’importance geomantique de certaines configurations du sol,
et que les mouvements artificiels de terrain, que Ton peut encore observer
sur I''emplacement de Efai-la, ne paraissent exolicables que par la geo-
mancie.

Pendant les temps legendaires qui ont precede la fondation de I’Etat de Au-
Igc, embryon de I’Etat annamite, e’est-a-dire anterieurement au iiF siecle avant
notre ere, les habitants de ces regions avaient la plus grande confiance dans les
sorciers et dans leur science ; mais la geomancie proprement dite n’apparait
guere que lors de la construction, en 255 avant J.-C., de C6-loa, ville en
spirale. La singuliere direction donnee a ses remparts eut pour objet de la placer
sous des influences favorables ; toutefois, il ne parait pas qu’on eut encore mis

Fig;. H.', 'ocr', 'review', false),
(161, '124', 'https://archive.org/download/lerituelfunerair00dumo/page/n161.jpg', '124

REVUE INDO-CHINOISE

en pratique a cette epoque les lois de I’ensepulturement geomantique ; celles-ci
ne penetrerent dans le pays annamite qu’avec les invasions chinoises.

Kn Chine, ces principes etaient depuis longtemps en honneur, on en relrouve
des traces an temps meme de Confucius qni ne tit que resumer dans ses ecrits
les traditions des anciens Chinois. II etait admis que I’heureux choix de I’eni-
placement d’une sepultiue etait la condition determinante du bonheur pour
la posterite du defunt, el (|u’on pouvait ruiner a jamais cette posterite en
violant la sepulture de I’ancetre et en dispersant ses ossements. Lorsque, vers
19G avant noire ere, I’empei''enr chinois Ivao-tsou(l) envoya I’ambassadeur
Lou-kia (2) porter des menaces a son general Tchao-to (3), lequel, vainqueur
des Aimamites, gardail pour Ini sa conquete et se proclamait roi, rargumeni
qui parut agir aver, le plus d’eflicacile sui'' I’esprit du rebelle fut la menace
de la destruction de ses lomheaux de famille.

■Ius([u’au ixf siecle de notre ere, les superstitions geomantiques des Chinois
vinrenl se greffer sur les croyances encore a derni sauvages des Annamites.
Cao-Hien fut le pi''emiei’ a lenr donner un corps; il ecrivit pour I’Annam un
Iraite de geomancie. La plus ajicienne manifestation geomantique enregistree
par les Annales annamites fut I’avenement au trone d’Annam, grace a Lheureux
choix de la sepulture de son pere, de I’aventurier Hinh Bo-linh, fds d’une
femme et d’une loutre. Ulterieurement, chacune des dynasties successives
|)roduisit une legende analogue ; nous donnerons ci-apres les trois legendes les
plus caracteristiques, cedes de Binli, de Tran et de Le, et nous terminerons cet
aperpu de la geomancie et de la necromancie chez les Annamites par ime
histoire po[)ulaire se rapportant a cette science religieuse.

I.E PHEMIEK liOl BINIl DOIT SON TKONE A l’hEUREUX CHOIX DE LA SEPULTURE
DE SON PERE (A''e et A7® sikcles)

Bans le village de Bam-gia, du chau de B.ai-hoang, vivait un ancien fonction-
naire nomine Binh Cong-truc 11 avail servi d’abord a BiroTig-nguyen-nghe en
(pndite de nha-tirung, puis comme thu''-sir de Hoan-chau ; comme il avanpait
en age il s’etait demis de ses fonctions ofticieiles et s’etait retire dans son pays
natal en compagnie de sa femme, qni s’appelait Bam-thi et qui etait beaucoup
plus jeune ([iie lui.

Un certain jour, Bam-thi s’etani rendue pres d’un etang voisin pour se
liaigner, et ayant depouille ses vetemenls a I’ombre d’nn epais bosquet
de bamboos, elle vit sortir de cet etang une loutre enorme qui s’avanca vers

(1) Pron. aiinuiiiite Cao-td

(2) lAiu-gia

(3) Trieu-da', 'ocr', 'review', false),
(162, '125', 'https://archive.org/download/lerituelfunerair00dumo/page/n162.jpg', 'RITUEL PUNERAIRE DES ANNAMITES

125

elle ; la frayeur fit evanouir la pauvre femme et quand elle reprit ses sens
elle se trouva conchee sur I’herbe, ayant a cote d’elle la loiitre qiii la rechaulfait
de sa fourrure et lui lechait les mains, llassnree et confuse Lout a la fois, elle
se hata de reprendre ses habits, s’eloigna de fetang et centra chez elle sans
faire pacta son mari de I’aventuce.

A quelqne temps de la elle s’apergiit qu’elle etait gcosse; elle comprit aloes
qu’il s’etait passe quelqne chose d’extcaordinaire pendant son evanouissement,
et pensa qiie la loutce devait etre quelqne Genie des eaux; elle accoucha d’lm
fils robuste et beau comme devait I’etre le fils d’un Genie. Quand il naqiiit,
la case fut comme baignee d’une lumiere docee et un ]iacfum delicieux se
cepandit dans fail'', ce qui pacut etce, pour la mere tout au moins, la preuve
certaine de forigiiie surnalurelle de son nouveau-ne. Idinh Cdng-trm mound
quelques annees apres sans avoir jamais soupconne que le fils de sa femme,
qu’il aimait comme un pere, n’etait pas son propre enfant.

. Plus tard, les habitants du village, qui connaissaient la presence de la loutre
dans I’etang lui tendirent un piege, la saisirent et la tuerent; apres quoi ils
mangerent sa chair et jeterent ses ossements sur le chemin. La pauvre veuve,
qui eut connaissance de ce fait, s’empressa de recueillir ces debris et de les
rapporter pieusement dans sa cabane ; puis, elle les enveloppa dans de fines
nattes de jonc tresse qu’elle cousit ensemble, les suspendit au-dessus du foyer
et dit a son fils : « II est temps de devoiler le mystere de ta naissance ; tu n’es
pas le fils de Qinh Gdng-tnr, les ossements de ton pm’e soni ici dans cette
natte. »

L’enfant grandit et devint habile a tons les exercices du corps. 11 excellait
surtout dans la natation ; personne ne pouvait comme lui rester plusieurs
heures sous I’eau. Quand il eut Page viril, il prit le nom de Binh Bo-linh.

Un jour, il arriva dans la contree un geomancien chinois qui se mit a obser-
ver le sol et a etudier les influences locales, afin de trouver une sepulture
favorable pour les restes de son pere qu’il portait avec lui ; lorsqu’il arriva pres
de I’etang il apercut un rayon rouge et brillant comme une flamme qui, sortant
de I’eau, atteignait au ciel I’etoile Thien-ma. 11 comprit que cet etang recelait
quelque chose de surnaturel et, comme il ne savait pas nager, il s’informa dans
le pays si quelqu’un ne consentirait pas a plonger jusqu’au fond ; E>inh Bo-lTnb
accepta de descendre au fond de I’etang. Quand il fut descendu il apergul,
debout parmi les herbes aquatiques, un cheval de pierce qui le regardait avec des
yeux vivants. Effraye, il remonta bien vite reiidre compte de la chose au Chinois
qui lui dit : « Prends une poignee d’berbes et va la lui offrir. » Binh Bp-lmh
plongea de nouveau et s’avanpa vers le cheval qui ouvrit les machoires et en-
gloutit la poignee d ’herbes.

Quand le Chinois apprit que le cheval avail mange I’herbe, il ne put contenii''
sa joie : a Voila, dit-il, la veritable sepulture magique! Celui (pii mettra les os
de son pere dans la bouche de ce cheval de pierce devieudra roi. Prends ceci.', 'ocr', 'review', false),
(163, '126', 'https://archive.org/download/lerituelfunerair00dumo/page/n163.jpg', '126

REVUE INDO-CHINOISE

dit-il a Binh Bo-linh en lui remettant un paquet d’ossements, enveloppe-le
d’herbes et fais-le manger au cheval de pierre ; quand je serai roi je te donnerai
louL Tor que tu voudras ». Idinh Bo-lTnh prit le paquet que lui tendait le Chinois,
renvelop])a d’lierbes, plongea, et avisant au fond de I’eaii une grosse pierre se
contenta de glisser dessous le paquet qu’il tenail. Quand ce fut fail il rejoignit
le Chinois qui, ne se doutant pas du subterfuge, le remercia et le quilla en
renouvelant ses brillantes promesses.

Le Chinois ayant disparu, Efinh Bo-linh courut chez lui, prit au-dessus du
foyer le sac qui contenait les ossements de la loutre, et I’ayant enveloppe
d’herbes il revint vers I’etang, plongea et presenta le paquet au cheval de pierre
qui I’engloutit sur le champ.

La prediction du geomancien chinois devait s’accomplir, mais non a son
profit : ce fut Binh Bb-linh qui devint roi. Il delivra I’Annam du joug des
Chinois et fonda la ville de Hoa-lir(i).

LE PREMIER ROI TRAN DOIT SON AVENEMENT AU TRONE A l’iIEUREUX CHOIX
DE LA SEPULTURE DE SON PERE (.Y7//e et XVe sihUs)

Les ancetres des rois Trfin exergaient autrefois, dans le village de Tu*c-mac, la
profession de pecheurs. Ce village de Tirc-mac fait partie de la sous-prefecture
de My-loc, departement de Thien-trirnng, province de Nam-dmh. C’etaienl de
ties pauvres gens gagnant penihlemenl leur vie, mais bons, charitables et tou-
jours prets a secourir ou assisler les gens malades et les malheureux.

Ce fut pour recompenser ces nobles qualites que le Ciel permit qu’un membre
de celte famille s’elevat jusqu’au Irone ; il fonda une des plus illustres dynasties
du Tonkin.

Voici le recit des circonstances extraordinaires qui precederent I’avenemenl
au trone du premier des rois Tran, et de celles qui amenerent plus tard la ruine
de celte dynastie (2).

Un geomancien chinois, venu en Annam pour exercer sa science et etudier le
sol avail tout d’abord visile la region des monts Tam-dao (3), il continuait son
voyage d’invesligalions vers Nam-dinh, apres avoir traverse Ha-noi, lorsqu’il
apergut pres du village de Nh;U-tao, de la sous-prefecture de Trieu-thien, un

(1) Nous avons public cette legende dans noire Etude historique et archeologique sur Hoa-
lu-, premiere capitate de I’.Annam independant, dynasties Dinli et Le (anterieure), 960 a 1010
de notre ere. Paris, Leroux 1893.

^2) Le premier roi de la dynastie des Tran regna de 1226 de notre ere a 1259; la dynastie
s’eteignit en 1409.

Un temple a ete construit, dans le village de Tu-c-mSc, sur I’emplacement de la maison ou
naquit le premier roi Tran. On remarque, dans la cour du temple, un stoupa ou tour boud-
dbique a sept etages.

(3) Le Tam-dao est un massif montagneux assez eleve qui ferme le fond du Delta tonkinois
sur la rive gauche du fleuve Rouge, en face de So-n-tay.', 'ocr', 'review', false),
(164, '127', 'https://archive.org/download/lerituelfunerair00dumo/page/n164.jpg', 'RITUBL FUNBRAIRE DBS ANNAMITES 127

terrain dont la configuration Ini parul lout a fait extraordinaire. II I’etudia, et
apres en avoir determine I’orienlation a I’aide de la boussole il se frotta les
mains avec tons les signes de la joie la plus vive.

A ce moment passait pres delui un paysan qui, I’outil sur I’epaule, revenait
de travailler dans son champ. Ge paysan qui se nommait Nguyen-c6 et qui
habitait le village voisin, voyant le geomancien si joyeux lui dit ; « Oh !
il parait que vous etes tombe sur un excellent terrain? » Le geomancien lui
repondit : « Get endroit est tellement favorable pour la sepulture, que celui
qui s’y fera inhumer selon le rite assurera le trone a son arriere petit-fils. )■>

« Si vous consentez, lui dit Go, a y enterrer les ossements de mon bisaieul,
je m’engage a vous donner autant d’argent que vous voudrez. »

Le Ghinois accepta et ils convinrent d’une somme de 100 ligatures et de 100
pieces de soie ; de plus le paysan promettait, quand il serait sur le trone, de
donner au geomancien la moitie du tresor royal.

Le lendemain Go apporta les ossements de son bisaieul ; le geomancien les
inhuma selon le rite et il dit au paysan : « Je reviendrai dans cent jours,
si d’ici la vous voyez I’orage eclater au-dessus du terrain et la hache de
foudre frapper la sepulture, c’est que le Giel aura confirme ma prophetie; hatez-
vous alors de deterrer les ossements de votre ancetre et de les porter dans
un autre endroit ». Ayant dit cela, il tourna les talons et disparut derriere la
digue.

Quarante jours apres cette scene un violent orage eclata sur la contree, et
la foudre tomba a plusieurs reprises dans la campagne. Go, ayant fait sa visite
ordinaire a la sepulture aussitot apres Forage apercut, dans les champs depen-
dants des villages de Bang-xa, de Tay-xa, de Tam-du’O’ng ainsi qu’autour du
tertre du tombeau, des pierres dressees comme des oreilles de chat (1) mais
n’en vit aucune sur la sepulture.

Il trouva ces choses extraordinaires, se souvint de la recommandation du
Ghinois et rentrant chez lui il dit a sa femme.

c( La foudre n’a pas frappe le tombeau, mais le geomancien ne m’a pas
trompe, nous sommes vraiment en possession d’une sepulture favorable ;
certainement, je serai roi. » Mais sa femme lui repondit : « Avant de devenir
roi vous devrez vous acquitter de votre promesse envers le Ghinois. Or, ou
prendrez-vous les 100 ligatures et les cent pieces de soie quand il viendra vous
les reclamer? De plus, n’etiez-vous pas fou quand vous lui promites de lui donnner
la moitie du tresor royal? Que nous restera-t-il pour tenir notre rang? »
Entendant ces paroles. Go fit un retour sur lui-meme el trouva qu’en effet
il avait eu tort de promettre autant de choses; il songea alors au moyen de se
soustraire a ses engagements et dit a sa femme : « G’est bien, taisez-vous, quand

(1) La hache de foudre en forme d’oreille de chat rappelle cette croyance presque univer-
selle qui attribue aux baches de pierre que I’on trouve dans les champs une origine celeste ou
tout au moins meteorique.', 'ocr', 'review', false),
(165, '128', 'https://archive.org/download/lerituelfunerair00dumo/page/n165.jpg', '128

REVUE INDO-CHINOISE

il reviendra je le tuerai; personae n’en saura rien et nous n’aurons rien du tout
a payer. »

Sa femme I’approuva pleinement.

Deux mois plus tard le geomancien revint dans le village ; les epoux Co
I’accueillirent avec beaucoup d’empressement et lui preparerent un repas
des plus savoureux. Le Ghinois sans defiance mangea abondamment, but
jusqu’a I’ivresse et tomba inerte sur le lit de bois.

11 etait minuit; les epoux Co prirent une corde, attacherent ensemble les
bi-as et les jambes du geomancien, puis le mari le chargea sur ses epaules
et sortit pour aller le jeter dans le fleuve.

La unit etait tres obscure, de gros nuages voilaient les etoiles et le meurtrier
voyait a peine a se conduire, cependant il parvint a gagner le bord du fleuve ;
alors d’un coup d’epaule il y precipita sa victime et s’enfuit.

Le corps roula sur la berge en pente, mais les eaux etant fort basses pendant
ce mois de printemps il n’alla pas tres loin et fut arrete dans sa chute par des
broussailles qui avaient pousse dru dans cet endroit.

Le lendemain, de bon matin, un vieux pecheur de la famille Tran venant jeter
ses filets a proximite entendit des cris sur le bord du lleuve; il s’approcha et vit le
Chinois, les pieds etles mains lies, couche dans les broussailles. Il le debarrassa
vite de ses liens, le releva et I’emmena dans sa jonque ou il le soigna, pansa ses
plaies et le traita avec beaucoup d’egards. Le geomancien, tres touche et recon-
naissant, raconta au vieux Tran comment il avait ete victime de Go et il ajouta :
« Vous m’avez sauve la vie, et sans me connailre vous me prodiguez vos soins et
VOS attentions, vous etes un homme de bien; pour vous recompense!'' je veux
vous donner le terrain danslequel Co a place les ossements de son ancetre. »

« Comment pourrez-vous, dit le vieux Tran^ disposer en ma faveur d’une
sepulture occupee i)ar un autre? »

« Ne doutez pas de mes paroles^ repondit le geomancien^ et obeissez-moi
en toutes choses. Preparez dans votre maison une hache de tonnerre, en bronze,
et une marmite pleine d’eau rouge ; au premier orage, quand vous entendrez
la foudre eclater, vous irez planter la hache sur le tombeau et vous repandrez-
I’eau rouge a I’entour. »

Le vieux Tran suivit de point en point les instructions du Chinois et un beau
jour, apres un orage, Co visitant comme d’habitude la sepulture apergut la
hache et I’eau rouge ; plein de joie et ne doutant pas que le Ciel n’eut ainsi,
malgre le crime, ratifie la prophetic du geomancien, il s’empressa d’exhumer
les ossements de son ancetre et de les porter ailleurs.

Avert! par le Chinois qui, cache dans les environs, ne cessait d’observer les
allees et venues de Go, le vieux Tran apporta les os de son pere et les inhuma
dans la sepulture ainsi devenue libre.

Le geomancien proceda aux ceremonies magiques usitees en pareil cas et
dit; (( Voila qui est chose accomplie, je salue en vous I’ancetre d’lme longue', 'ocr', 'review', false),
(166, '129', 'https://archive.org/download/lerituelfunerair00dumo/page/n166.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

129

posterite de rois ; vos descendants seront illustres et je suis heureux d’etre
I’auteur du changement de fortune de votre maison.

(( En echange de ce service je ne vous deinande que de laisser a vos enfants
et petits-enfants des instructions pour qu’ils assurent aux miens une nourriture
suflisante. Gardez-vous d’abandonner cette sepulture ! si vous la delaissiez
ou si vous deveniez ingrat, votre fortune s’evanouirait. Apres ma mort, mes
enfants trouveront un papier sur lequel j’aurai, moi aussi, consigne mes instruc-
tions et pendant la suite des siecles, si votre dynastie etait en peril, un de
mes descendants se rendrait aupres des volres pour leur rappeler leurs devoirs
et conjurer le malheur. »

Le vieux Tran remercia le Chinois et celui-ci s’en retourna dans son pays.

frois generations s’ecoulerent ; la famille du vieux pecheur avait pris place
parmi les plus distinguees du royaume; un de ses membres^ Tran Thu-do^ etait
tout puissant et premier conseiller du trone ; un jour, le dernier ne de la famille^
nomine Tran Khanh, qui venait d’atteindre sa neuvieme annee et qui etait d’une
beaute si remarquable qu’on en parlait dans tout le royaume, fut mande a la
cour. G’etait a la lin de la dynastie des Ly, la princesse Chieu-thang avait
succede a son pere Hue-thong dans le gouvernement de I’Annam, et regnait
sous le nom de Ly Chieu-hoang ; elle fut seduite par la beaute de Tenfant et
le garda comme page.

Le jeune homme s’acquitta si bien de ses nouvelles fonctions que la reine ne
voulut plus s’en separer. Elle avait coutume de lui faire apporter le bassin de
cuivre dans lequel elle se lavait le visage, et quand elle avait plonge ses mains
dans Teau elle se plaisait a I’asperger en poussant des eclats de rire. Lui,
s’amusait beaucoup de cette plaisanterie ; mais un jour, qu’il racontait cela a son
oncle Tran-thu-do, celui-ci lui conseilla de ne pas se laisser mouiller ainsi le
visage mais de recueillir I’eau dans le pan de son habit.

Le lendemain, la jeune reine reprit son jeu favori et langa a la figure de son
page quelques gouttes d’eau, mais celui-cG se reculant, tendit le pan de son
habit et les recueillit avec toutes les marques du plus profond respect.

La princesse comprit que son page n’etait plus un enfant, elle cessa de jouer
de cette fagon avec lui et se prit a I’observer serieusement ; elle reconnut alors
qu’il joignait de telles qualites morales a ses perfections physiques qu’elle
i’epousa et abdiqua en sa faveur.

ll fut le premier roi de la dynastie des Tran (i). Pendant son regne il regut la
premiere visite des descendants du Chinois geomancien ; ils venaient lui faire
part des premieres recommandations qu’ils avaient trouvees dans le testament
de leur aieul. 11s furent magniliquement recus et s’en retournerent combles
de presents de toutes sortes.

(1) Tran Thai-tong regut en ellet le trone des mains de sa femme, la dernim’e princesse de
la dynastie des Ly, fan [tib de notre ere. 11 regna 23 ans.

RilueL funeraire

9', 'ocr', 'review', false),
(167, '130', 'https://archive.org/download/lerituelfunerair00dumo/page/n167.jpg', '130

REVUE INDO-CHINOISE

Les petils-lils de ceux-ci revinrent plus lard sous le regne de Gian-djnh (1) ;
ils venaient transmettre la secoiide parfie du leslanient, conlenant des
coiiseils propres a reslaurer la dynasLie qui s’eiiondrait sous les intrigues et les
crimes de la lamille royale; ils furent inal reeus et parlirent mecontents.

11s revinrent deux ans plus lai d, sous le regne de Trung-quang (2) ; ils ap-
portaient la troisieme parlie du testament du geomancien; celte troisieme pailie,
qui ne devait etre remise qu’au cas oil les descendants du vieux Tran seraient
convaincus d’ingratilude envers les descendants du Cliinois, disait : « Le mo-
ment est venu d’accomplir les deslinees du Giel; ouvrez, par un .canal, une
communication entre le tleuve Phd-vat el le lleuve Tliai-diro’ng. »

Le roi Triing-quang, esperani coosolider son pouvoir qu’il sentait lui
ecliapper, et pousse par une sorte de crainte superstitieiise, obeit a I’ordre
posthume, mais il se trouva que le trace du canal coupait I’artere magique
de la sepulture de Tancelre, et la dynastie I’ut ruinee.

Le geomancien avail puni ringraiitude du dernier des Tran (3).

Les rois de la lamille Tran sont inhumes dans le huyen de iNgu-lhien de la
piovince de Thai-binli.

Le nom de Ngu-thien a ete change sous la dynastie des Le en celui de Hirng-
nhan (4-).

LE FABLIAU DU GEOMANCIEN

llistoire tonkinoise du xviiie siecle

Vers la lin de la dynastie des Le vivait, au phu de Tir-so n dans la province
de Bac-ninh, un cultivateur intelligent et bon mais un peu pretentieux; on
I’appelail ttirc.

La province a cette epoque elait fort Iroublee; les rebelles Tay-so-n sillon-
naienl le pays el les gens etaient dans la misere ; la famille Hire n’echappait
pas au sort commun et ne savail comment faire pour subsister.

Un jour, que toutes les ressources etaient epuisees, la femme dit a son mari:
(( Les bullies sont morts, les digues sont coupees, la teire ne nourrit plus le
cultivateur, I’liomme de talent nepeut plus vivre de son pinceau, que comptez-
vous faire? » el elle ajoula :

« Que ne vous failes-vous medecin? »

(1) Gian-dinh-de monta sur le Iroiie eii 14U7, apres uiie inleri-uption dynastique de neut ans
pendant laquelle le Irone elait tombe au pouvoir ctes usurpaleurs Hd.

Triing-quang-de (Tran Qui-klianhj, succeda I’an l4lu a Gian-dinh son oncle, detrone
a la suite d un souleveiueul populaire.

(3) Triing-quang, le dernier des Tran, eut une lin miserable ; vaincu par les troupes
rlunoises il dui se reiugier au Laos, oii il tut poursiiivi el pris par le general cliinois Tru-ong-
plio. Un I’embarqua pour le conduire a Peking, mais le mallieureux roi, ne voulant pas
survivre asaruine, parvint a tromperla surveillance de ses gardiens et, pendant la Iraversee,
se precipila dans la mer. La uynaslie avail regne pendant Ibd ans et avail lourni 14 rois.

(4) Aiiiiales dyiiastiques annamites (Dai viiH sir ky).', 'ocr', 'review', false),
(168, '131', 'https://archive.org/download/lerituelfunerair00dumo/page/n168.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

131

Le mari lui repondit : « La profession de medecin est tres difficile et tres
delicate, si je me trompe dans la prescription des remedes je f''erai mourir mes
inalades; non, je ne veux pas me faire medecin. »

(( Alors, luidit sa femme, failes-vous sorcier. »

(c L’arl du sorcier, repondil-il, est anssi difficile et aussi delicat que I’arl du
medecin. Si je me trompe dans mes predictions on se moquera de moi, el
personae ne me consullera plus. »

« Ne songez-vous done a aucun expedient, dit la femme, et nous faudra-t-il
mourir de faim? — Je songe, dit le mari, que beaucoup de gens trouvent une
foule de moyens d’existence dans les emplois publics; pourquoi, comme eux,
ne pourrais-je devenir fonclionnaire ? Je connais a Thang-long un mandarin
nomine Lan; il est fort obligeant, il me prendra comme employe. 11 vaut mieux
vivre en travaillanl pour d’aulres, que s’ exposer a mourir de faim en voulanl
rester son maitre. » — Mais ceci ne fut pas du goiit de la femme : « Comment?
dit-elle, mais vous serez presque un domestique, et si vous vous trompez dans
voire service vous recevrez surement des coups de baton, ce qui est tres
humiliant et tres douloureux. »

Le mari la rassura. — « Je ne suis pas un lettre, dit-il, mais j’ai assez d’ins-
truction pour eviter les grosses erreurs, et je ne sera pas battu. »

Le jour suivant 1 se rendit a Thang-long, aupres du mandarin Lan et lui
demanda la faveur d’etre employe dans son pretoire.

Le mandarin Texamina, lui trouva la physionomie agreable et ouverte ;
voulant juger de son savoir il lui posa cette question ; « Depuis quand existe la
ville de Thang-long? »

tfiix repondit sans hesiter : « Depuis Tru-orng-ba qui en fut le fondateur ».
Satisfait de cette reponse, le mandarin le queslionna de meme sur diverses
choses et les reponses qu’il obtint le satisfirent enlierement ; il Tallacha done a
son service.

Bientot mis a son aise par Taffabilite du mandarin, et heureux d’avoir pu
enlin trouver une occupation lucrative pour sauver les siens de la misere. Dux
se lit illusion sur ses propres merites et devint oulrecuidant; a tout propos
il donnait, hardiment el sans y etre convie, son avis sur les questions qui se pre-
senlaient. Un jour on apporta devant lui, au mandarin, deux lettres annongant
de nouvelles revoltes des paysans dans les provinces de Tuyen-quang et de Bac-
ninh. Le mandarin, en lisant ces lettres, entra dans une grande colere el s’ecria ;
« Les villages brCdent, les gens sont tues, le pays appartient aux malfaiteurs,
comment faire pour ramener Tordre dans ces malheureuses provinces ! »

Dux prit la parole el dit : « Vous etes le premier mandarin de la province,
votre pouvoir est grand; si le people se souleve, si les pirates le ruinent,
n’est-ce pas un peu votre faute ? »

Le mandarin, surpris, repondit avec humeur : « Crois-tu qu’ils me demandent
mon avis pour se revolter et vivre de brigandages? »

9.', 'ocr', 'review', false),
(169, '132', 'https://archive.org/download/lerituelfunerair00dumo/page/n169.jpg', '132

REVUE INDO-CHINOISE

« Non certes, poiirsiiivil Birc, mais quand les gens souffrent^ an lien de les
secourir vons les traitez dnrement ; qnand ils s’egarent, an lien de les exhorler
el de les eclairer sur lenrs devoirs vous les faites saisir et frapper par les sol-
dais; voila ponrquoi ils se fonl rebelles et pirates. De plus, comme les autres
mandarins en fonl autant dans les autres provinces, i! est a craindre que les
troubles ne se bornent })as aux seuls gouvernements de Tuyen-quang et de
Bac-ninh, mais envaliissent tout le royaume. »

Le mandarin Lan prit fort mal rhomeiie de son employe; il le fit saisir
par ses sbires, lui fit adminislrer trenle coups de rotin et le chassa de chez lui.

Dire, honteux et meurlri, revinl au phu de Tir-som, raconla en pleurant
son avenlure a sa femme et celle-ci se mit a pousser des lamentations qui
ameulerent tout le quarlier.

Un bonze taoiste, qui passait par la, altire par les cris, s’approcha el s’in-
forma de la cause de cette desolation. Dire sortit dans la rue et lui dit son
malheur.

« Ilelas! je pleure parce que mon mailre m’a batlu et chasse; j''avais pu,
dans le pretoire du mandarin, trouver un emploi lucratif et voila que je
I’ai perdu et que les miens sont retombes dans la misere. Que faire desor-
mais, et quel metier enlreprendre ? »

Le bonze le conseilla el lui dit : « La richesse et la pauvrete sont Tune el
I’autre des dons du Ciel; il ne convienl pas plus de se I’ejouir immoderoment
dans la fortune que de se desesperer dans le malheur. Ayez de la resi-
gnation et peul-elre le sort changera-t-il. »

En disant ces mots il lui remit le livre de geonnancie de Ta-ao (I) et ajoula :
(( Yous ne pourrez jamais savoir toules les matieres contenues dans ce livre,
mais etudiez-le neanmoins, et le peu que vous en retiendrez suffira a vous
faire vivre avec votre famille. »

Dire remercia, prit le livre et se mit a I’etudier, de jour et de nuit, avec
une ardeur sans pareille. Un jour, excede de faligue, il s’endormit et vit
en songe vingt personnages s’approcher de lui et le prier de venir se pro-
mener avec eux. 11 les suivit en riant et leur dit :

« Je suis tres heureux de me promener avec vous, mais je ne vous connais
pas pour des gens de mon pays ; d’ou venez-vous done? »

Un d’enlre eux lui repondit : « Nous sommes des astres et le Maitre du
Ciel nous a charges d’une mission sur la terre ». Il s’eveilla a ce moment et
pensa que le Ciel, en lui envoyant ce songe, avail voulu I’encourager dans
ses etudes de geomancie.

11 devint rapidement ires verse dans cede science et se plaisait a dire de
lui-meme qu’il etait le rneilleur eleve de Ta-ao. Sa renommee s’etendil au
loin; il ne se passait pas dejour oil il ne fut consulle sur Templacement et

(1) C’est le nom d’un geomancien fameux, auteur de livres tres connus au Tonkin,', 'ocr', 'review', false),
(170, '133', 'https://archive.org/download/lerituelfunerair00dumo/page/n170.jpg', 'RITUEL FUNBRAIRE DBS ANNAMITES

133

rorientation favorable d’une maison ou d’line sepulture, cela lui rapporlait
beaucoup d’argent.

Un jour, qu’il avail bu de I’eaii-de-vie plus que de raison, il dit a sa femme :
« Le Ciel a cree les hommes, c’est au Ciel qu’apparlient, le soin de les nour-
rir; c’est done du Ciel que je tire chaque jour ma nourriture et Nguyen, le
bonze taoiste, en me donnant ce livre de geomancie, n’a ete que I’interme-
dinire du Ciel; ne craignez plus la misere dfeormais, comme vous auriez pu
la craindre si j’etais rcsle soumis aux caprices du mandarin Lan. »

La femme lui repondit : « 11 est certain que le bonze Nguyen nous a rendu
un tres grand service en vous donnant ce livre de geomancie, et vous devriez
lui en garder une reconnaissance eternelle ; mais ce livre est etrange, il pre-
tend que ie bonheur des vivants depend des morts; voila des choses que je ne
puis comprendre, vous plairait-il de me les expliquer? »

Idirc repondit : « Les ossements des parents sont les racines de I’arbre dont
les fils et les neveux sont les feuilles; quand les racines plongent dans de bonne
terre, les feuilles sont vertes et florissantes, mais quand les racines plongent dans
de mauvaise terre les feuilles fletries restent sans seve et sans eclat. »

« Voila qui est bien profond, dit la femme, et je ne comprends guere ces
savants raisonnements ; mais ne craignez-vous pas de vous tromper dans votre
science divinatoire et de ruiner ainsi les gens? — Souvenez-vous de vos premiers
scrupules ! »

Le mari, repris par son outrecuidance, repondit. — « N’ayez crainte, je sais
a fond la geomancie, je suis ainsi savant que Cao-vuro''ng et Quach-phac (1),
je ne saurais me tromper ni nuire a ceux qui ont recours a moi. »

Un jour, qu’il allait a la sous-prefecture de Uong-nban, il rencontra un
homme qui I’arreta et lui dit : « Oil done allez-vous et comment vous appelez-
vous? )) Il lui repondit : « je m’appelle Uifc, je suis geomancien et je me
promene. Mais vous-meme, comment vous appelez-vous et que faites-vous? »
L’etranger repondit : — « Je suis du territoire de Minh-chau et je m’appelle
Tir-chau; j’ai beaucoup etudie les sciences et principalement la geomancie,
je cherche un homme dont je puisse faire mon ami et mon associe, mais jusqu’a
present je ne I’ai pas encore trouve. »

Uifc ecouta ces paroles et voulut savoir a quoi s’en tenir sur I’etendue des
connaissances geomantiques de son interlocuteur, il I’interrogea done en ces
termes :

« Vous etes, dites-vous, tres verse dans la connaissance des principes divina-
toires tirfe de la terre, avez-vous done parcouru les montagnes et les fleuves du
monde? »

« J’ai pmetre, dit Tir-ch^, les mysteres et les secrets des fleuves apparents
et caches.

(1) Cao-vu''o-ng, ou le roi Gao est Cao-bien; Quach-phac est un geomancien annamite.', 'ocr', 'review', false),
(171, '134', 'https://archive.org/download/lerituelfunerair00dumo/page/n171.jpg', '134

REVUE INDO-CHINOISE

(( Le fleuve qui prend sa source dans la montagne Xa-sich coule jusqu’au
Heiive Hoang, on il se divise en deux brandies ; Tune vers le Nord se aide
aux fleuves Vi et Kinh, arrive a la monlagne Il6-kh4u et se divise en ncuf autres
branches. La seconde, vers I’Ouest, traverse les rivid’es Le et Gian, atleint le
pied du mont Ban, traverse la rivid’e Ha et descend sur le territoire annaniite
jusqu’au Cha-nbi (1).

La montagne C6n-16n se divise en deux chaines dont la premid’e s’appellc
Thanh-long, (le Dragon bleu), et la seconde Bach-ho (le Tigre blanc). Celle du
Dragon bleu s’etend du mont Cm jusqu’au pays de U et au pays de Yen ; de
plus elle traverse le royaunie deTuc-than. Celle du Tigre blanc traverse le j)ays
de Liro-ng, le pays de Kinh, et le pays de S6’ jusqu’a la montagne Ngu-lTng, jmis
elle entre dans le royaume annamite, atteint le royaume de Cao-mien, puis le
royaume de Xiem-lhanh jusqu’au pays de Van-tirmig.

Dire resta tout interdil devant un savoir aussi vaste et il dit : — « .le suis
un ignorant aupres de vous ». — Tir-cban a son lour Tinterrogea.

« Les lois du Ciel sont bees a celles de la Terre dans le grand arl divinatoirc ;
combien comptez-vous d’etoiles au Ciel ? »

Dire repondit : « 11 y a Tetoile du Dragon bleu qui appartient au royaume
de Trinb et au royaume de Tong; Tetoile du Sombre Cuerrier (Iluyen-vu) qui
appartient aux royaumes de Ngo et de Te ; Tetoile du Tigre blanc (Bacb-bo)
qui appartient aux royaumes de Loel de Tran, et Tetoile du Moineau bleu (Cliu-
tiro’c) qui appartient aux pays de Trieu et de So’.

(( Les etoiles de premiere grandeur sont au nombre de mille qualre-cenl-
soixante, et les etoiles inferieures sont au nombre de onze mille cinq-cent-vingts. »

A son tour Tir-cban fut emerveille et complimenta Dire puis, tons deux,
satisfaits Tun de Tautre, resolurent de voyager de concert et de se livrer
ensemble a la recherche des lieux les plus favorables aux sepultures.

Deux ou trois jours apres ces evenemenfs, les deux nouveaux amis ren-
contrerent, sur la route, un vieillard qui les invita a venir se reposer dans sa
maison, ils acceptiu’ent. Quand ils furenl entres, le vieillard les fil asseoir,
se prosterna devant eux et leur dit ; « ,1c sais que vous eles deux geornanciens
illustres; on m’a dit, dans ma jeunesse, quo le mont Chung renfermait un
endroit tres favorable a la sepulture ; celui qui pourra s’y faire enterrer assurera
mille siecles de bonheur a ses enfants; si vous consenlez a determiner cct
endroit magique je vous donnerai autant d’argent quo vous voudrez.

Ils accepterent, et, sous la conduite du vieillard, ils se dirigerent vers le mont
Chung. Quand ils y furent arrives ils commencei’ent leurs etudes et leurs inves-
tigations, mais en pure jierte ; quelque science ipTils deployassent, Tendroit
propice restart toujours introuvable; enlin, apres dix jours de recherches^ a
bout de forces, ils dirent ensemble.

( I ) (i’esl un des nonis du Toule-sa[), au Caniljodge, on le Irouve sur de vieilles earlcs annamites.', 'ocr', 'review', false),
(172, '135', 'https://archive.org/download/lerituelfunerair00dumo/page/n172.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

135

« Le Genie da sol nous egare; la veine de la terre est introuvable, il ne
saurait y avoir de sepulture magiqiie dans cet endroit. »

Us n’avaient pas acheve ces mots qu’ils apereurent, sortant de derriere iin
rocher, un vieillard qui leur dit severement:

« Pourquoi manquez-vous ainsi de respect an Genie du sol? »

11s repondirent : « En quoi done avons-nous manque de respect au Genic
du sol? ))

« C’est, dit le vieillard, en exercant la geomancie sans y etre suffisamment
prepares ; vous etes des ignorants, et dans I’impossibilite on voiis vous trouvez
de decouvrir les secrets de la terre, vous vous en prenez au Genie du sol.

Les deux amis, irrites d’entendre ce vieillard mettre en doute leur savoir,
repondirent avec aigreur : « 11 est possible que nous soyions des ignorants, mais
depuis I’antiquite jusqu’a cc jour on a compte im grand nombre de geomanciens
celebres, d’ou vient done qu’aucun d’eux n’a encore |)u determiner la sepulture
magi que de la montagne Chung ? »

Le vieillard repondit ;

(( Iloang-phuc et Cao-viro’ng ont decouvert les secrets d’un grand nombre do
territoires ; Ta-ao et Hoa-chinh, de leur cote, ont etendu leurs recherches sur la
jilus grand partie du royaume, mais aucun d’eux n’est venu jusqu’ici, cette terre
n’a encore ete vue par aucun veritable geomancien ; il ne faut done pas dire que
personne ne pent lui ravir son secret. »

Les deux amis baisserent la tete et s’huniilierent car ils reconnaissaieiit qu''ils
etaient en face d’un veritable savant.

« Pardonnez-nous, dirent-ils, nous sommes vraiment des ignorants, mais do
grace dites-nous le secret de la montagne et indiquez-nous I’endroit mysterieux
on git le bonheur. »

Le vieillard ne repondit pas a cette priere, mais il reprit apres un silence :
« .le lus autrefois admis devant I’Empereur du Ciel et j’enlendis a sa cour traiter
des destines de I’Annam. L’Empereur c(yieste, irrite des crimes dupeuple anna-
mite, avait resolu d’envoyer sur la terre la con.stellation Iloac, sous la figure de
plusieurs geomanciens, afin de determiner I’emplacement d’une sepulture
lieureuse et susciter ainsi, pour I’avenir, une nouvelle dynastic de rois a cet
infortune pays. Il est facile de voir que vous n’etes ni I’un ni I’autre les
geomanciens envoyes par le Ciel. »

A ces paroles Hoang-phuc se rappela soudain le songe qu’il avait eu autrefois,
lorsque les etoiles lui etaient apparues. Il le raconta a son ami et tous deux se
tournerent vers le vieillard pour se prosterner devant lui, mais il avait disparu.

Ils redescendirent la montagne, n’osant pas retourner dans la maison de celui
pour qui ils clierchaient un lieu de sepulture, et ils revinrent chez eux.

Uuand Birc fut do retour dans sa maison, il prit les livres et tous les
accessoires de geomancie et les jeta au feu, ce que voyant son fils lui dit :

« Ou avez-vous fait? mon pere, vous avez aneanti ce qui, jusqu’a ce jour, a fait', 'ocr', 'review', false),
(173, '136', 'https://archive.org/download/lerituelfunerair00dumo/page/n173.jpg', '136

REVUE INDO-CHINOISE

vivre notre famille, et ce qiii aurait pu m’aider moi-meme a faire vivre la
mienne dans I’avenir, car je desirais vous succeder dans votre art. — Le
pere repondit :

« 0 mon fils, j’avais cru jusqu’alors etre un savant et je viens, a la montagnc
Chung, de reconnaitre ma compile ignorance ; I’argent que j’ai gagne en
pratiquant la geomancie ne saurait compenser la peine que j’eprouve en son-
geant au dommage que j''ai pu causer inconsciemment a des generations entieres,
en determinant a la legere des lieux de sepulture.

G’est pourquoi j’ai brule mes livres et mes intruments, afin d’eviter qu’il no
soient recueillis par d’autres, et continuent ainsi a nuire aux hommes et a mon
pays. ))

LE DEUIL

Quatre jours seulement apres la mort commence le deuil complet (thanli pliuc
pour les parents; on fait ce jour-la un grand repas dont le nombre des
invites est en proportion de la fortune de la famille.

Les vetements de deuil sont en coton blanc, I’etoffe doit etre d’autantplusgros-
siere que le defunt est un plus proche parent ; ils ne sont pas ourles. Les fils
pour le deuil de leurs parents, les epoux pour le deuil des epoux portent des ve-
tements en fibres de bananier ou de ramie grossiere, c’est le grand deuil ; il con-
vient d’ajouter qu’on ne le porte ainsi que pendant les obseques, et a chaque
ceremonie sacrificatoire au cimetiere ou dans le temple des ancetres. Les gens
riches, seuls. portent le vetement de bananier. Pendant toute sa duree, en dehors
des circonstances que nous venons d’indiquer, le deuil est uniformement porte
par tons les membres de la famille et consiste en v^ements de coton blanc.

Quand on porte le vetement de bananier ou de ramie, on chausse des bottes
assorties au vetement; les femmes portent des sandales de paille. Le vetement
de dessous s’appellecdiada;d; ilesten coton blanc, a larges manches. Une piece
d’etoffe de meme couleur est cousue au collet de cet habit et pend dans le dos,
on I’appelle p/ti( idn I®? piece du fardeau. Une autre piece d’etoffe est
attachee par devant, a I’endroit du coeur, elle porte le meme nom ; Tune et I’au-
tre sont symboliques de la lourde peine qui pese sur les epaules et sur le coeur.
La ceinlure est formee d’une corde de bananier ou de ramie dont I’extremite,
comme le Lord de tons les vetements, doit etre effilochee.^

La coilTure consiste a denouer les cheveux qui retombent sur les epaules et a
placer, sur la tete, une couronne de feuilles sechesde bananier oude paille; on
appelle cette coiffure, selon le cas, mu chuoi ou mil r&m. Les enfants pour le
deuil de leurs parents portent cette couronne de la grosseur du poignet; elle est
retenue sous le menton par une corde de meme espece. Lesgendres, les parents
eloignes et les allies ne portent qu’une tres mince couronne dont la mentonniere
est en coton.', 'ocr', 'review', false),
(174, '137', 'https://archive.org/download/lerituelfunerair00dumo/page/n174.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

137

Les ffimmes reunissent et attachent leiirs cheveux au ras do la tele au moyen
d’une bande de cotpn blanc de bait pouces de longueur, et les laissenL flolter
sur leurs epaules. Elle portent, de plus, un voile de coton en forme de capulct
qui leur couvre en partie la figure el retombe par derriere sur les epaules ;
ce voile est en ramie pour les filles et les brus du defiint ; il est en colon pour
les nieces, on appelle Tunet I’autre mu-nian ; les parentes eloignees, cousines,
etc., portent seulemen I le turban blanc.

Le bMon de deuil, celui sur lequel les plus proches parents s’appuient pour
suivre les funerailles, doit etre, nous I’avons dit deja, en go vong pour le deuil
d’une mere, et en bambou pour le deuil d’un pere ; le go vong est I’doecocca
sinensis, dont le bois leger sert a faire des instruments de musique, et dont les
fruits sont oleagineux. Ces batons doivent avoir, dans un cas comme dans I’autre,
la meme forme symbolique : mi-partie ronde, mi-partie carree, afin de figurer
le ciel et la terre ; c’est la partie carree qui doit reposer sur le sol, et il faut
rigoureusement observer de ne pas renverser les fibres du bois, c’est-a-dire que
la base carree du baton sera taillee dans la partie la plus rapprochee des
racines ou du tronc de I’arbre qui I’aura fourni. Le baton doit avoir deux
thie&c et demi de longueur, c’est-a-dire environ un mMre, et arriver ainsi a la
hauteur du coeur d’un homme courbe ou de la ceinture d’un homme debout.

La duree du deuil d’un pere ou d’une mere est de trois ans ; on appelle le
premier tram-thoi ^ le second tic thoi ^ Les enfants de la femme
de second rang doivent porter, pendant trois ans, le deuil dela femme depremier
rang de leur pere. En cas de remariage, les enfants d u survivant remarie ne por-
tent qu’un an le deuil du parent defunt. Pendant cetle annee, lesenfanis appellent
le second mari de leur mere cha ghe, et la seconde femme de leur pere, meghe.

Les enfants de la femme de premier rang portent, pendant trois mois seule-
ment, le deuil des femmes de deuxieme et de troisieme rang de leur pere. 11s
portent egalement pendant trois mois le deuil de leur nourrice.

La duree du deuil pour un oncle ou une tante est d’un an, mais il est a
cette regie generate quelques exceptions, par exemple quand il s’agit d’une tante
paternelle qui ne meurt pas celibataire ; le deuil dans ce cas se reduit a neuf
mois. — Le deuil des cousins estde cinq mois, celui des grands oncles ou grand’
tantes de trois mois. Le mari doit porter le deuil desa femme pendant un an.

A I’expiralion de ces diverses periodes on brule les velements de deuil, ou
bien on les jetle dans la riviere; si on les incinere, on doit en enterrer les
cendres dans un endroit special.

Les fonctionnaires en deuil de leurs parents obtiennent toujours un conge de
neuf mois, qu’ils passent dans la relraite.

Pendant la duree d’un deuil on doit s’abstenir de rapports charnels, de boire
du vin, de manger de la viande et de frequenter les lieux de plaisir. Ce sont la
les prescriptions du Gia-le, mais on doit reconnaitre qu’elles ne sont pas toujours
rigoureusement suivies; toutefois, les gens bien eleves s’y conforment dans l:i', 'ocr', 'review', false),
(175, '138', 'https://archive.org/download/lerituelfunerair00dumo/page/n175.jpg', '138

REVUE INDO-CHINOISE

mesure du possible, surtout en ce qui concerne la privation du thealre et des
festins publics; et s’ils n’observent pas strictement la continence, ils evitent
tout au moins de se marier ou de prendre une femme de second rang alors
qu’ils sont en deuil.

.lusqu’a la fin du dix-huitieme siecle on appliqua des peines severes au perc
de famille dont une des femmes concevait pendant la duree d’un deuil ; i! etait
condamne a une forte amende et devait^ en outre, subir la bastonnade el I’expo-
silion sur la place publique.

be livre annamile Cong giw tiep ky (1) donne ainsi la raison de I’abrogalion
de cetleloi, ou plutOt de la tolerance dont sont I’objetceux qui I’enfreignenl, car
elle n’a pas disparu du Code, et on en trouvera le texle parmi les documents
qui formenl I’appendicede ce livre.

(I Uncertain soldal, nomme Nguyen Tuyen-an, originairc deThoi-ca, dans la
province de llai-diro-ng, elant de service a Ila-noi, passaitlous ses loisirs a elu-
dier el a approfondir des sujetslilteraires et philosophiques ; mais sa pauvrele et
les exigences do son service ne lui permettaienl pas de I''aii''e de grands progres.
Toulcfois, il ne laissail pas que d’avoir acquis une certaine reputation el loule
la cour connaissait le soldat poele.

« Une nuit, comme il etait de garde a la porte d’un des appartemenls du pa-
lais, oii le roi se recreait avec de hauls dignitaires, il fut mande en presence du
souverain qui lui dit :

« Auciin (Jr ces seigneurs nJi pu me donner le second vers dece distupue (2),
dont je viens de composer le premier vers snr le charme de ceile nuit noire ; on
te dit tres habile, je gage que tu vas rdussir Id oil Us out dchoue. »

(( Le soldat s’avanca limidement, prit connaissance de la composition royale
el ecrivil, en regard, iinvers qui lacompletail a merveille.Le roi et les seigneurs
applaudirent; le soldat, dispense desormais de tout service militaire, fut place
comme eludiant aupresde professeurs de la capitale. Ses succes furenl rapides
eteclalants; refu le premier aux examens du palais il pul pretendre au plus
brillant avenir.

(f Comme il se Irouvail un jour dans son pays, a se reposer de ses Iravaux, il
aperrut une jeune lille adorablement belle dont il devint epris, et il parvint a se
faire agreer par sa famille. Le jour du mariage, le perc de Nguyen Tuyen-an
mourut, et le nouvel epoux dut, avant la consoinmalion du mariage, prendre
le deuil de trois ans. Respectueux dcla loi, lepauvre hommevecul aupres de sa

(2) II s’iigit d’uii geni’e d(^ composition liUeroire compi-eiiant seulement deux plirases exac-
lemeiit construites de la inerne I''av-on, el dont la secoiide complete la premiere. Les dicloiis,
les apliorismes, les apophtegmes sont toujours preseiites sous cette I''orme, extrenienicnt I''ami-
liere aux letires chinois et anuamites.

Les Cliinois appelleiit cette ligure de i-lietoimiue toua''i (correspoudance, opposition), les .\n-
lumiites Lappelleiil ciru doi (phrase double) ; e’est a proprement parler, une anlithese.', 'ocr', 'review', false),
(176, '139', 'https://archive.org/download/lerituelfunerair00dumo/page/n176.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

139

femme comme un etranger, mais telles fiirent ses souffrances morales qii’il
mourut avanl la fm de son deiiil.

« Qnand le roi apprit cet evenemcnl, il s’empressa d’adoucir celle loi inlui-
maiiie et, depuis lors, les epoiix ne sont plus separes pendant le temps du
deuil. ))

COLTE DES ANCfcTRES

An sein des plus pauvrcs families, dans les cases les plus miserables, il
existe chez les Annamites un endroit special consacre aux aucfHces. One table,
voire une simple planche disposee on etagere regoit. aiix epoques anniversaircs
et aux dales consacrees, les (ablelles des ascendants defimts.

Les fiimilles riches font construire, pour le culte des ancelres, a I’Est de
lenr maison, un edifice dont I’importance est en raison de leiir richesse et
de leiir rang. Les plus considerables se composent d’un temple proprement
dit, (kmque de deux ailes ou d''edicules independants en retour, formant ainsi
les trois cotes d’une cour dans laquelle se placent les membres de la lamille
lors des ceremonies. Le temple contient fautel, les accessoires du culte et
unearmoire pour renfermer les tableltes. Le batiment de gauche abrile le
cotfre dans lequel sont contenus les livres de la famille : genealogies, diplomes,
etc., et les vetements de ceremonie. Le batiment de droitc sert de cuisine pour
la preparation des aliments offerls en oblation.

D’aidres temples plus simples ne se composent que d’un seul batiment a
trois travees. Dans celle du milieu on dispose fautel, dans celle de gauche
farmdireaux livres de famille et aux vetements, dans celle de droile far-
moire aux tableltes et les accessoires du culte.

Les meubles rituels pour garnir le temple des ancetres sont les suivants ;
un autel pour recevoir les tableltes, une table pour les olfrandes ; une estrade
basse couvcrte d’une nalle pour folficiant; un brule-parfums ; un vase pour
fencens, avec une petite palette ; une bougie de cire vegetale ou une lampe ;
un tableau de priere ; un vase pour le vin du sacrifice ; un plateau et des lasses ;
une cuiller et des baguettes; une cuvette de cuivre sur un pied de bois;
une serviette et un fourneau. Ces meubles et ustensiles ne doivent, dans au-
cun cas, servir a un autre usage.

On ne conserve que les tableltes des quatre generations ascendantes, a
partir du pere y compris. Le jour du sacrifice, on les lire de I’armoire ou du
cotfre dans lequel elles sont communement renfermees, on les debarrasse de
leur etui et on les aligne sur fautel dans fordre suivant, en commencant par
la gauche : trisai''eul, trisaieule ; bisaieul, bisaieule ; aieui, aieule ; pere, mere.
Quand une generation vient s’ajouter aux quatre aulres, on convie tons les
parents a une ceremonie qui a pour objet do mettre tin au culte des trisaieux,
dont on enterre les tableltes sousl’autel meme, dans le sol du temple.', 'ocr', 'review', false),
(177, '140', 'https://archive.org/download/lerituelfunerair00dumo/page/n177.jpg', '14U

REVUE INDO-CHINOISE

La tablelte funeraire {Than chu jji^ est renfermee dans un etui de bois
laque, de couleur rouge, termine a la parlie superieure par une table formant
un fronton lout autour ; (fig. 82) I’aspect en est tres simple et sans ornement ;
seul, le pied est decore d’une sorte de grecque doree. En liaut de la face ante-
rieure de I’etiii existe une ouverture circulaire, d’un centimetre et demi de
diam^re environ, sertie d’un molif dore figurant des flammes. L’elui s’enleve
et decouvre une boite oblongue egalement de couleur rouge, placee verlicale-
ment, fermee sur trois cotes seulement et dont la partie superieure est decou-
verte (fig. 83); le quatrieme cotebeant, qui est la face anterieure, laisse voir la

Fig-. — Tabli’tte des ancetres Fig. 83. — Tabictte diibar-

recoiiverle de son etui- rassee de I''etui.

tablette funeraire, entieremenl blanche. Elle doit, autant que possible, elre faite
en bois dejujubier {go ido), mais les pauvres diablesprennent volontiers un bois
quelconque dans la serie des bois tendres et commons. Les riches recherchent
le bois desantal (go bach ddo) qui est tendre, leger et odorant. Le bois dejuju-
bier est particulierement indique parce qu’il passe pour se moins conserver
dans la terre que les autres ; il convient en eflet, lorsqu’on a enterre les tablet-
tes funeraires, que leur decomposition s’opere le plus rapidement possible^
afin qu’on n’en relrouve plus de traces si Eon venait par la suite a fouiller et a
retourner le sol.

La forme el les dimensions de la tablelte sont fixees ; elle doit avoir quatre tac
de largeur a la base du socle, en souvenir des quatre saisons de Fannee (1),

(1) Les douze divisions de I’annee sont : ti Swu a dan ^ mao $|J thin ti
ngo mui ^ than ^ d&a ^ tuat hg-i', 'ocr', 'review', false),
(178, '141', 'https://archive.org/download/lerituelfunerair00dumo/page/n178.jpg', 'RITUEL FUNBRAIRR DES ANNAMITES

141

trente feun de largeur de lace en souvenir des 1 rente jours du mois, et douze
feun d’epaisseur en memoire des douze heures du jour (1). En mesures euro-
peennes, cela donne 9^ "V"! de largeur a la base, 67 de largeur a la tablette
propremenl dite^ 272 m/m de hauleur tolale, et 27 m/m d’epaisseur.

La tablette est en realite formee de deux planchetles superposees (fig. 85) et
maintenues en place par une coupe oblique d’assemblage et leur encastrement
common dans la mortaise du socle ; cet assemblage est mobile. Quand la tablette
est dedoublee, la face peinte de la plancbelte exterieure s’appelle phan diea
et celle non peinte de la seconde planchette nai ham ^ P§- La face
phan dim rcQoit une inscription apparente, qui se delache en noir sur la pein-
ture blanche, couleur du deuil, etdonl la redaction est de forme dedicatoire.

Celle de notre gravure (fig. 84) dit : Respectueusement offerte par le fils pieux
Van thanh, a son pere, le seigneur Le, surno^nme Ai lien (ami du Lotus), de son
nom litteraire Hiro’ng vien (jardin parfume), docteur de deuximie classe du
concours de Vannee Canh-thin, de la dynastie actuelle (2).

Fig. 85. — Tablette detnont^e laijsant voir la ta-
Fig 84. — Tablelte isolee. blette exterieure, le socle et la tablette interieure.

C’est le fils aine qui ofire la lablette ou^ a son defaut, celui a qui incombe
le soin du culte hieonig lioa, ou de I’encens et du feu : son nom figure en bas
et a droite de I’inscription; quand le defunt devient I’objet d’honneurs ou de
litres posthumes, le nom du fils disparait etest remplace par I’enumeration de
ces titres.

(1) Ce sont a propremeut parler des veilles de deux heures.

)7iE) Hienkhao hoang trim Canhtk''mkhoa, denhi gulp
tien si, ti,i- Hii-o-ng vien, liieu Ai-lien, Lephuqudn, than chu {him lie Van thanh phung qr).', 'ocr', 'review', false),
(179, '142', 'https://archive.org/download/lerituelfunerair00dumo/page/n179.jpg', '14^

REVUE INDO-CHINOISE

La lace inlerne ou noi ham de la tablelte qui n’esl recouverle d’aucune pein-
liire, possede uiic. enlaille, iiiic sorle dechainpleve prol''ond de cinq inillimeires,
large de im i;enLiinelre el demi, el haul de quai lorze cenlimelres, les bords en
soul ladles en biseau. Celle enlaille coniienl I’inscripliun cachee, celle qui
duiine le noin reel el personnel du morl (lu lablelle exlerne ne donnanl que le
nuin culleciil'' de I''aindle, les lilies el les surnoins), la dale de sa naissance el
cede de sa moil. Exeinple : E’ (sur le chauipj. Tablette funeraire de Pham,
deuxleine /ila de son pere, surnonime t\m\ du Loins, de son notu /^7^era^V^^)ardin
parl’ume, ancien docteur de. la di/nastie actaelle.

(sur le cole gauche) : Aye de lvenle-nea['' ans, ne a L’keure liiin, le viny-
lu’ine Jour du quah ieine niois de I’an nee Cixnh lhan.

u" (sur le cole droit) ; Morld I'' he are iNgo, le quinzieine jou)’ du doitzierne
inois de I''annee Man lual (1

« La parlie superieure, dil le Cia-le, doil ligurer une lele; elle esl ronde en
memoire du Ciel ; une enlaille en travel’s ligure la bouclie el le menlon, el
deux Irons laleraux represenlenl les oreilles d. En realile, chez les Annarniles
du Tonkin, le sommel de la lablelle esl arrondi simplemenl comme le sommel
des sleles, el on ne voil aucune ligne pouvanl ligurer une bouche el un menlon;
la lablelle esl complelemenl lisse el blanche. Toutelbis, deux Irons soni I''oi''es
dans Fepaisseur el vont, de chaque cole, aboutir dans la rainure inlerieure qui
[lorle ITnscriplion cachee, en lace du caraclere liguranl le nom propre du dehml,
comme pour lui donner de Pair {i).

lloiiiKj tru''u CO (ten-sl, huy yhim, nr Hwo-ny-vien, hieii Ai-iten, de nhi hang, thunchu.

=E.-y It ^ Canh than

men, tie nijaijH nhi thop nit(a, thin bat sinh laru-ng link, turn thap ctrii tue.

> - )X}3c ^ T M + S. H Muulual nien, thap nhi nyiiytH,

doji) nyii nlojl, nyo hid chuny.

(^2^ (Juaiid, a la inaisuii, on jirocede a la redaclioii de la tablette luneraire, le lettre charge
de ce sum se livre a une pelile cereiiionie qui est le rellet d une tres ancieuue coutuiiie clii-
nuise ; tenant d une niaiii la tablette et de I’autre un pinceau, il trace dans I''air, avec ce piii-
ceau, au-dessus de la tablette, des signes coinpliques, des griiuoires de him, en disant rapi-
deinent ;

(Hem thien thien thunh.
diem dia dia Huh.
dihn nhi nhi tiny,
etc. diem muc mac minh. etc.

« Je peins le ciel ; que le ciel suit pur ! (au-dessus de la toinbe).

« Je peins la terre; que la terre suit divinernent lavorable ! (c’est-a-dire (ju’elle exerce
une beureuse intluence sur la posterite du mort).

« Je peins les oreilles; que les oreilles entendent !

u Je peins les veux ; que les yeux distinguent claii''emenl >; !', 'ocr', 'review', false),
(180, '143', 'https://archive.org/download/lerituelfunerair00dumo/page/n180.jpg', 'RITUEL FUNBRAIRE DBS ANNAMITES

143

Les tableltes sont, en dehors des jours de eereaionic, recouverles de leurs eluis
reclangulaires en bois et placees dans une armoire.

Le chef de la farnille doit, chaqiie matin, venir saluer les ancetres ; il se
lient devanl laporle el s’incline profondement. II en est de meme quand il part
en voyage ou qu’il rentre chez hii apres une absence de quelque duree.

Les ceremonies, devanl I’aulel des ancetres, ont lieu les premier et quinzieme
jours de chaque mois; c’est le chef de la iamdle qui dispose lui-meme les objels
dans le temple et qui ofticie. Le matin du jour dit, il balaye avec soin I’inle-
rieur et essuie lu poussiere qui s’est deposee sur les meubles ; puis il prepare les
lleurs et les fruits, aligne les tableltes sur I’autel qu’il garnit de brule-parfums et
autres objet religieux coiitenus dans les armoires. Quand tout est aiusi prepare,
les membres de la famille se groupent el la ceremonie commence. Des lasses
de riz elde vin sont d’abord deposees devanl chaque labletle et on place une
poigneede puille devanl la table du brule-parfums; le chef de la lamide, avaiil
comme apres la ceremonie, precede a des ablutions des mains et du
visage.

Les jours de grande fete les ancetres ne doivent pas etre oublies, et toute re-
jouissance publique doit etre precedee d’une visile a I’autel domesiique et d’une
oblation. Ces grandes fetes, que les Annamites appellent tk sont les suivanles.

1° Le tet de Nguyeti-ddn ), le premier jour du premier mois. Les

tableltes sont deposees sur I’aulel des la pomte du jour, el on prucede au.\ cere-
monies riluelles apres avoir re^u la premiere visile de I’annee nouveile. Lette
premiere visile est aitendue avec anxiete, car le bonheur de toule I’annee depen-
ura de la qualite el de la moralite du visileur. Les tableltes doivent rester
sur I’autel jusqu’au quatrieine jour; on avertii aims, ceremonieusement, les
ames des ancetres, que les fetes du nouvel aii soul lerminees, el qu’elles
peuvent relourner sur le Plateau sourciUeux qui est le paradis de I’Uuesi, puis,
apres une derniere oblation, on recouvre les tableltes de leiu s etuis et on le.-^
replace dans le tabernacle.

Le seplieme jour du premier mois, qui est consacre au dieu de la cuisine,
on sacrilie egalemenl aux ancetres.

io Le tel de Tkanh-Minh leiroisieme jour du troisieme mois. L’est

la fete dite de la Lumiere pure. On I’appelle encore la fete des Aliments /ruids,
parce qu’on doit, ce jour la, eviter d’allumer du feu et qu’on est par consequent
oblige de manger froid. Cette coulume elrange dale d’un edit imperial chinois,
rendu I’an i4(J avant noire ere.

be Grool rapporle cede coulume (V. les Fetes aiinuelleniLiit celebrees a Emoui : op. cil. p.
18, note) ; mais a’apres lui, les (.liiuois procedenl a cede ceremonie au cimetiere meme, devant
la tosse ueaiile, apres que le ceicueil y a ele descendu, el le Icdre peint la labletle en y
ligurant reellemenl une bouclie, des oreilles, des yeux, etc., a mesure qu’il prononce les
pbrases. Au Tonkin, la scene se passe a la maisoii mortuaii''e et on lait seulement un simu-
lacre de [leinlure.', 'ocr', 'review', false),
(181, '144', 'https://archive.org/download/lerituelfunerair00dumo/page/n181.jpg', '144

REVUE INDO-CHINOISE

3o Letet de Boan-Ngu ■^) le cinquieme jour du cinquieme mois. C’est
imcfete compliquee au cours de laquelleles Annamiles se livrenla des pratiques
extrernemenl variees. lls doivent proceder a la destruclion des vers inleslinaux
qu’ils peuvent avoir, par une ingestion de fruits verts et d’herbes crues que
beaucoup ne supportent pas, et par le repas ^Wides cinq visceres amers qui est
exclusivement compose des mets suivants : foie, coeur, poumon, rein et rale. —
On en olTre aux ancelres.

4o Le let de Tning-Thu (4^ WO ou du Milieu de Cautomne, le quinzieme
jour du huitie ue mois. C’est la fete des enfants ; on I’appelle encore la fete des
lanlernes ou la fete de la Lune.

50 Le tet de Triing-Dwo-ng |^), le neuvieme jour dn neuvieme mois.

Outre ces fMes a dale fixe, il est des fetes moins importantes on les ancetres
ne doivent pas etre oublies, telle la fete des premices on Ton doit leur offrir les
premiers fruits ou le premier riz de I’annee, et loujours avec le ceremonial
prescrit pour les rites des premier et quinzieme jours du mois.

Quand un evenement marquant se produit dans la famille, il faut en donner
avis aux ancetres; lors, par exemple, de la naissance d’un enfant, le nouveau-ne
porte dans les bras de sa mere est presenie sur I’autel, par son pere qui se
[irosterne quinze fois devant les tableltes.

Lorsqu’un fils est promu a ime dignite d’un certain ordre qui a pour effet
d’anoblir ses ascendants, cetie nouvelle est proclamee devant les lablettes avec
un ceremonial particulier. Le fils, objet de la favour royale doit, s’y preparer
plusieurs jours a I’avance par lejeuneet I’abstinence. Des fleurs, des fruits,
des mets sent disposes, des la veille, sur I’autel en face des lablettes debarras-
sees de leurs etuis et noy^es dans la fumee de fencens qui brule devant cha-
cune d’elles. Sur une table placee a I’Est du temple sont deposes, avec la letlre
officielle conferant le litre honorifique, des feuilles de papier jaune, un encrier
et un pinceau.

Quand tout le monde est reuni, le plus lettre parmi les vieillards de la famille
s’approche de la table, saisit le pinceau et trace, sur le papier jaune, une copie
du diplome officiel qu’il remet ensuite au fils promu. Gelui-ci la saisit, la place
dans le brule-parfums et, apres s’etre prosterne, il I’incinere en disant : « Qu’il
me soit permis d’incinerer ce papier afin que, dans le sejour des morts, il vous
fasse savoir que, tel jour, tel mois, etc., votre fils a ete touche par la faveur
royale et promu a la dignite de . . . . ce qui vous confere les titres et qua-
lites posthumes de. . . . ». Le detail des ceremonies est regie par le Gia-le ;
elles peuvent varier comme objet, mais elles sont a pen pres toutes les memes
comme pratique. 11 nous suffira done de donner ici la description d’une de ces
ceremonies, de celle, par exemple, du premier jour de I’annee, pour avoir une
idee de toutes les autres.

Au milieu de la cour, devant le temple, on a prepare un autel avec un brule-', 'ocr', 'review', false),
(182, '145', 'https://archive.org/download/lerituelfunerair00dumo/page/n182.jpg', 'RITUEL PUNERAIRB DES ANNAMITES

145

parfums^ deux flambeaux et une tasse d’eau pure ; en avant de I’autel^ par
lerre, une botte de paille ; sous I’autel, un grand pot plein de vin de riz. Les
membres de la famille se sont places de la facon suivante :

Au premier rang et en face de I’autel, le chef de la famille avec sa femme
legitime. Si la mere du chef de famille est encore vivante, elle se place enarriere
de son lils du cote de I’Ouest. Sur le meme rang, a gauche, se placent les oncles
du chef de famille.

Au second rang, ses freres aines.

Au troisieine rang, ses freres cadets.

Au quatrieme rang, ses fils et ses neveux.

Au cinquieme rang, ses petits-lils et pe tits -neveux.

A droite, au premier rang se placent les tantes du chef de famille.

Au deuxieme rang, ses soeurs ainees et ses helles-soeurs:

Au troisieine rang, ses soeurs cadetles et les femmes de ses freres cadets.

Au quatrieme rang, ses lilies ^ses brus.

Au cinquieme rang, ses petites-lilles et les femmes de ses petits-fils.

Aux deux portes lateralesse tiennentdeux parents charges du role de maitres
des ceremonies et, sur le cote des groupes de famille, deux autres parents
I''aisant roflice d’aides ou d’assistants. Sur I’autel principal, dispose en gradins,
on place : sur le gradin superieur, les tablettes ; sur le deuxieme gradin, I’ofifrande
du vin et du the ; le troisieme gradin est laisse vide ; sur le quatrieme on place
les fruits.

Sur la table des offrandes, on a dispose un plateau avec des tasses de the et
des tasses de vin de riz, un vase d’eau, un petit cochon cuit coupe en deux dans
sa longueur, des poissons cuits, du riz, du hachis, du sel, de la saumure, une
cuvette pleine d’eau et une serviette. Tons les mets et les accessoires doivent
etre presentes dans un grand etat de proprete.

Pour placer les tablettes, le chef de la famille ouvre le tabernacle et dit ;

« Qu’il nous soit permis de prendre les tablettes de nos ancetres et de les
deposer sur I’autel. »

Quand les tablettes sont placees, les maitres des ceremonies disenl :

(( Prosternez vous. »

Le chef se prosterne. 11 en est ainsi chaque fois qu’il apporte quelque chose
sur I’autel. Les maitres des ceremonies disent a haute voix la prescription du
rituel, et le chef execute le mouvement ou Paction commandes.

11 est assiste par les deux acolytes dont nous avons parle precedemment ; ils
se tiennenp soit derriere lui, soit de chaque cote de lui, I’accompagnent dans
tons ses mouvements et se prosternent avec lui.

Le vin doit etre offert trois fois. Quand toutes les olfrandes ont ete deposees
sur I’auleL cerernmnieusement, le chef prend le tableau d’oraison et en donne

Rituel funeraire 10', 'ocr', 'review', false),
(183, '146', 'https://archive.org/download/lerituelfunerair00dumo/page/n183.jpg', '140

REVUE INDO-CHINOISE

lecture a haute voix. Ce tableau, qui reste a demeure sur I’aulel evoque, en
les appelant par leur nom, dans I’ordre de preseance, les ancetres dont les
tableltes sonl sur I’aulel, les prie d’accepter les offrandes et de donner a la fa-
rnille la paix el la prosperite.

L’officiant reprend sa place devant I’aulel, se proslerne, puis se place a cote
de sa femme, pres de la table aux offrandes et regoit Thommage de lous les
membres de la famille. Les hommes a gauche, les femmes et les filles a droite
se prosternenl devant lui a deux reprises. Le plus age des parents s’approche
de lui accompagne des deux plus jeunes qui tiennent. Tun une coupe I’autre un
vase plein de vin de riz : ils s’agenouillent. Celui qui lierit la tasse la presente
au second qui la remplit de vin, puis, la remet au vieillarJ, lequel I’olfre au chel
de la famille en lui disant ; <s. Puissiez-voiis jouir des cinq bonheurs, et assurer
a loute la famille de longues annees de paix et de prosperite. »

Le chefboit la tassse de vin, pendant ce temps le vieillard et les deux enfanis
se prosternenl quatre fois devant lui. Puis le chef presente sa tasse que Ton
remplit de nouveau, el I’offre au vieillard qui la vide a son lour, se prosterne
encore deux fois devant lui el olfre ensuile du vin a tout le monde, Le lout se
lermine par un repas, dont les fruits el la viande offerts sur I’autel font les frais,
et on se separe apres avoir fait devant le temple de nouvelles prosternations.

Lorsque, en dehors des ceremonies periodiques, on veut donner aux ancetres
une fete speciale, on doit les consulter sur le jour qui leur convient le mieux.
A cet effet on choisit, sur le calendrier, un jour favorable parmi les trois pre-
miers jours du mois, el le maitre se presente, velu de ses habits de ceremo-
nie, devant I’aulel des ancetres sur lequel on a prealablement depose deux sa-
peques : toute la famille est groupee par ordre de preseance et on a allume des
naguettes d’encens.

Le chef de la famille dit alors ; « Nous demandons respectueusement a nos
ancetres de nous autoriser a leur donner une fete speciale tel jour du mois pro-
chain. »

En disant ces mots il jette les deux sapeques sur la table ; si elles tombent
Tune et I’aulre pile ou face, cela indique un refus de la part des ancetres et on
recommence alors I’operation en indiquanl im autre jour, et ce jusqu’a ce que
les sapeques, en relombant, presentent chacune une face differenle.

Les jours anniversaires de deces, on sacrifie parliculierement a la tablette de
I’ancMre honore ce jour-la; la ceremonie doit avoir lieu de bonne heure, avant
huit heures du matin.

VISITES AUX CIMETIERES

Les sacrifices sur la tombe ont lieu aux jours anniversaires, ainsl qu’aux quln-
zieme jour du premier mois, quinzieme jour du septieme mois et quinzieme
jour du dixieme mois, qui sonl plus parliculierement, pour les Annamites, les
jours des morls.', 'ocr', 'review', false),
(184, '147', 'https://archive.org/download/lerituelfunerair00dumo/page/n184.jpg', '147

RITUEL PUNERAIRE DES ANNAMITES

I

Quelqucs jours avant ces dates consacrees, on procede au nettoyage des tom-
beaux, ce sont les parents pauvres qui sont charges de ce soin par le chef de la
famille, lequel leur remet les instruments necessaires a cet effet ; il les remunere
de leur temps et de leurs peines selon sa fortune personnelle et en proportion
de I’importance des biens du culte.

Tons les membres d’une meme famille se preparent a la visite des tombeaux
par le jeune et I’abstiiience de tout plaisir. Lejour etant arrive, on dispose sur
line table portative du poisson, de la viande et du riz, ainsi que de la farine de
ble pour sacrifier au Genie du sol, et on transports le tout au cimetiere. Le chef
de la famille, accompagne de deux assistants, se prosterne deux fois devant le
tombeau, puis, tons trois y ajoutent de la terre et se prosternent encore deux
fois. Quand tout est ainsi en ordre, on place une natte sur le sol et une autre
natte sur le tumulus, afm d’y deposer les offrandes ; ou bien on dresse une sorte
d’autel devant lequel on procede aux memes ceremonies que devant les tablettes,
dans le temple des ancetres.

JO,', 'ocr', 'review', false),
(185, '148', 'https://archive.org/download/lerituelfunerair00dumo/page/n185.jpg', 'LAME APRES LA MORT

Apercus escliatologiqves

Nous avons^ au debut de cel ouvrage, assiste un moiibond dans son agonie,
nous Tavons vu inourir, nous avons suivi toutes les phases du degagemenl
de Tame, de I’ensevelissement du corps, el nous avons accornpagne le cortege
funeraire jusqu’au lornbeau. On a pu se convaincre que toutes les prieres
qui ont ete dites, toutes les pratiques qui ont ete mises en ceuvre autour du
cadavre ou a son sujel n’avaient en vue que Tame et sa destinee. Les Annamites
sont done proibndement spirilualisles et Tame est le seul objectif de leur rituel
funeraire. Nous ne saurions abandonner cetle ame au redoulable seuil de
I’inconnu sans tronquer notre sujet et laisser un travail incomplet.

Pour les bouddhisles et les neo-bouddhisles la mort n’esl pas an terme
delinitil'', mais la (in d’une simple periode qu’on pent assimiler a un mouve-
inent de rotation, comprenant la naissance, la vie avec son cortege de mi-
seres, la vieillesse, la mort, I’expiation dcs fautes el le retour a la vie terreslre.

Cette rotation perpetuelle, encliainant les transmigrations, a pour but de
permeltre a I’arne de perfectionner, d’affmer son essence par la pratique des
vertus de charite et de renoncement.

Apres chacune de ses existences terrestres, Fame va expier ses fautes par
une serie de tourments subis dans des enfers differents et, quand ellc en sort,
elle agagne ou perdu de sa qualite proportionnellement a I’importance de
ses merites ou de ses torts; e’est ce qui determine la nature de sa transmigra-
tion nouvelle. Si elle a gagne, elle revient sur la terre dans une condition
superieure a la precedente; si au contraire elle a perdu, elle renait dans
une condition inferieure, et elle peut rneme descendre, dans I’echelle des etres,
jusqu’aux infimes degres de la vie animale.

La sanction supreme de cette loi, qui est le dogme fondamental du boud-
dhisme, e’est I’etat de purete absolue. L’ame acquiert la sagesse divine, la
science de I’inconnaissable ; elle s’affranchit defmitivement de la maliere et
sort du cercle des transmigrations. Ce terme, ou plutot cet etat est ce qu’on
appelle le Nirvana (1).

(1) Aucune question dogmatique n’a ete plus controversee que cetle du Nirvana. Les uns,
prenant le mot dans sa stricte signification A’extinclion (comme une flamme qui s’eteint), y
voient I’aneantissement total du nioi.

Les autres, au contraire, considerent le Nirvana comme I’etat de beatification supreme par
y extinction du desir et de la souffrance, la delivrance de la necessite de renaitre. Les diffe-
rentes ecoles philosophiques n’ont jete aucune lumiere sur la question, pas plus du reste que
les exegetes modernes.

La plus grande latitude est laissee au bouddhiste a ce sujet; il est egalement orthodoxe', 'ocr', 'review', false),
(186, '149', 'https://archive.org/download/lerituelfunerair00dumo/page/n186.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

149

Cette conception de Fame est d’une remarquable purete, d’un ideal haute-
ment metaphysique; mais, comme il advint de toutes les revelations, celle-ci
apparut trop simple aux theologiens et aux dogmatistes ; ils la compliquerent
au point de la denaturer.

Lesbouddhistes annamites se font de Tame une idee plus anthropomorphique;
ils lui supposent des organes et partant des besoins, des desirs^ des souflrances
et des joies. Afin d’eclairer ses pas au sortir du corps, ou allume des bougies,
on lui indique les voies a suivre, ou lui donne de I’argent pour payer les pas-
sages, on lui offre des aliments.

LAme souffre, et pour la soulager on prie pour elle ; ou brCile des invocations
ecrites, on fait raumone, on donne de I’argent aux monasteres et aux temples;
on jeune.

Elle est sujette a la tristesse et pour la rejouir ou lui envoie, dans I’autre
monde, tout ce qui pent etre de nature a lui faire plaisir: des meubles, des
musiciens, deschanteuses, des domestiques, etmeme des moyens de locomotion,
chevaux, barques et palanquins (1).

La superposition des trois doctrines est encore venue, en pays annamite,
compliquer les idees spiritualistes, et le peuple accepte volontiers, sur un pied
d’egaliteparfaite^ des croyances qui semblentmutuellements''exclure ; sespretres
les admettent egalement et ils se tiennent pour quittes envers la critique en se
dispensant de les expliquer.

En general, ils confondent vaguement Fame propreraent dite, la personnalite
subtile, perfectible, soumise a la loi bouddhique de Feternelle transmigration,
avec Fame des Confucianistes, qui ne transmigre pas, etd’autresesprits, demons
errants ou sedentaires, engendres par les croyances taoi''ques ou transmisparles
traditions brahmaniques. L’armee innombrable d’Indra avec ses quatre grands
marechaux et ses trente-deux generaux; les esprits du ciel, de la terre, de Fair,
s’enchevetrent et tournoient dans Fetroit cerveau des pauvres bonzes annamites,
y produisant la confusion la plus grande. On ne saurait leur en vouloir de leur
ignorance; les monasteres ne sont pas au Tonkin comme au Cambodge, par
exemple, des colleges conservateurs de Forthodoxie; les bonzes, livres a eux-
memes depuis le regne de Minh-Mang ou furent abolis les grades sacerdotaux,
comprennent ce qu’ils peuvent des livres religieux, qu’ils apprennent surtout a
lire et a reciter par coeur, sous la direction d’autres bonzes qui ont fait leurs

de croire, avec les metaphysiciens de I’ecole Maliayana, a la perissabilite du moi et au neant
total des choses, et de croire, au contraire, a l”immorta!ite de Tame humaine dans uu
etat de bonheur absolu, comme le professent les hinayanistes. — Les bouddhistes chinois
marquent leurs preferences pour un paradis moins metaphysique dont nous parlerons plus
loin.

(1) Un de nos amis nous rapporte qu’il a vu recemment offrir ainsi, dans les environs de
Hanoi, une victoria de forme franpaise, avec son attelage de deux chevaux et son cocher a
I’europeenne; ces objets, toujours en papier, sont toujours rendus avec une rare perfection, et
un remarquable souci des moindres details.', 'ocr', 'review', false),
(187, '150', 'https://archive.org/download/lerituelfunerair00dumo/page/n187.jpg', '150

REVUE INDO-CHINOISE

eludes de la meme fa(^on. Ils trouvent done tres sage de se contenter de mots et
de ne pas insister sur les definitions difficiles.

Ils admettent la presence reelle et la permanence des ames de leurs
ascendants dans les tablettes ancestrales, sans que leurs convictions dans le
chatimenl aux enfers et le relour sur la terre de ces memes aines en soient
amoindries.

Ils parlenl bien de doubles^ d’esprits vitaux, qui se separent de fame au
moment de la morl, mais leur relation avec celle-ci ne s’enchaine pas logique-
menl, et ni les bonzes ni les pbilosophes ne sont a ce sujet parfaitemeni
(faccord entre eux. II n’en saurail etre autrement dans un pays ou I''analysc el
la controverse n’exislent pas.

11 nousfaut done nous bonier encore, dans ce domaine, a la simple observa-
tion, en essayant pour f intelligence des fails d’en identifier et d’en eclairer la
provenance. On ne s’etonuera pas des contradictions qu’on rencontrera ca el
la dans le texte de ce livre, elles existent dans les croyances et dans les pratiques
memes que nous nous efforconsde decrire le plus exactement possible.

Le monde occulte des Annamites esi people d’innombrables legions d’etres
invisibles dont faction sur les vivants est considerable. 11 en est de bienfaisants,
veritables anges gardiens qui guident, inspirenl, conseillent, reprimandent.

II en est de malheureux qui attendent de la priere des mortels un adoucisse-
ment a leur sort, defaide et des consolations. II en est de redoutables, contra
faction desquels il convient d’etre toujoiirs en garde. Elnnemis acharnes du
genre humain, ils dechainent tons les tleaux : la guerre, la famine, les maladies,
la discorde. On les apaise par des ofifrandes de victuailles, de la monnaie de
papier; on les ecarte par des formules ecrites, des amulettes, des tantras, des
dharanis. C’est farmee immense des Ma (1) sans cesse en mouvement pour le
mal, contre laquelle les sorciers, les magiciens et les bonzes epuisent a perpe-
tuite les ressources de leurs rituels.

(1) Les ma sont les soldats de Mdvu des Louddliistes ; ce sont des demons puissanls qui
habitent le Ciel Parnnirmitavas'' avartita (qui exerce un pouvoir sur les metamorphoses pro-
duces par d’autres). . . Mara se dit Ma vn-o-ng en sino-annamite.

« Les Mara sont les plus redoutables ennemis de Bouddha et de sa doctrine, qui present
principalenient de chercber a vaincre la sensualite par tous les moyens possibles ; aussi
emploient-ils une foule de moyens pernicieux pour, empeeher les bommes de suivre cette
docirine. Dans ce but. ils |irennent souvent des formes Immaiiies et paraisseni dans le monde
comme pbilosophes heretiipies, seducteurs et tyrans. Shalivamouni lui-meme eut beaucoup a
soutfrir de leurs persecutions; et son oncle iJevadalt", qui cberclia a le contrarier de toutes
les nianieres, est regarde comme une emanation de Mara. La duree de la vie du roi de ces
demons egale environ dix mille millions d''annees bumaines ; car, mille six cents de ces
dernieres ne font qu’nn jour de sa vie; et il vit dix-buit mille de ces annees. » (Note de
Klaproth, Koue Ki, op. cit.)

Klaproth, on le voit, appelait egalemeni Mara les soldats et leur chef; les indianistes
modernes n’ont pas confirme cette maniere de voir. II faut done dire les soldats de I’armee de
Mara et non les Mara.', 'ocr', 'review', false),
(188, '151', 'https://archive.org/download/lerituelfunerair00dumo/page/n188.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

lol

Les esprits sont accessibles a la crainte, ils n’agissent que dans I’obscurite
et la nuit est d’autant plus a redouter qu’elle est plus noire. La lumiere
de la lune, des torches, des lampes, les gene ; celle du soleil les met en
fuite. Ils craignent le chant du coq ; c’est pourquoi I’image du coq est un
talisman qui figure sur la porte des maisons annamites pour en interdire
I''acces aux diables et auxiantomes. Le tigre aussi est pour eux un epouvantail ;
ce qui n’empeche pas le tigre de personnifier le mal dans les traditions confu-
cianiques. Enlin les esprits ont peur des petards, et c’est pourquoi Ton
fail, de ces innocentes mais bruyantes pieces d’artifice, une aussi grande
consommation dans toutes les circonstances ou Ton craint les mauvaises
intluences occultes.

Les ames des malheureux qui sont morts accidentellement ou de misere, sur
les chemins, dont le corps n’a pas re^u de sepulture et dont personne ne s’oc-
cupe, errent a la suite des nuages noirs, dans la pluie, et se reposent dans les
branches des arbres ou des buissons. C’est la qu’on leur fait I’offrande de I’en-
cens et du feu ; les aumones qui leur sont destinees sout suspendues aux ra-
nieaux et racines adventives des arbres, sous forme de paquets de papier
monnaie, de pots a chaux hors d’usage, de souliers, de chapeaux et de vete-
ments de papier,

Les £imes de ceux qui sont morts noyes dans les fleuves, dans la mer, hantent
les endroits ou ils ont peri ; dies sont redoutees des bateliers. Ceux-ci leur
olfrent des sapd(ues, des tresors d’or et d’argent en papier, qu’ils accrochent
aux buissons de la rive; brulenta leur intention des batonnets d’encens a I’avant
de leur jonque.

Parmi les fantomes qui inspirent aux Annamites autant de compassion que de
terreur, tigurent les affames ; ce sont les pretas, monstres hideux qui

occupent dans I’echelle des dieux un degre superieur a celui des damnes (1);
ils habitent, d’apres certains auteurs, un enfer special qu’on appelle le lokanta-
RiKA-NARAKA ; mais on les rencontre encore dans les environs des lieux ou ils ont
vecu et dans les faubourgs populeux des villes. c( Dans le monde des hommes, dit
Spence Hardy, erre une sorte de preta qu’on appelle nyhamatanha, leurs
corps brident sans cesse, ils sont toujours en mouvement, ne peuvent demeurer

(1) 11 y a six degres ou conditions de I''existence, on les appelle luc dno
voies (Sanscrit gati) ; ce sont les conditions de :

Esprit celeste, Thien Sanscrit deva
Homme, Nho-n A, manuchya.

prxi

Demons Tu la asura.

Demons de la faim, Ngo Qui 9^, preta.

les six

Animaux, Xuc sink ^
Damnes, Bia Nguc

, TIRISAN.
NARAKA.', 'ocr', 'review', false),
(189, '152', 'https://archive.org/download/lerituelfunerair00dumo/page/n189.jpg', '152

REVUE INDO-CHINOISE

au meme endroit plus de la duree d’lme chiquenaude. 11s doivent vivre un kalpa
(out entier (1); ils ne recoivent jamais ni aliment ni brenvase (2). »

Le Kandjo^ir parle en ces termes: « Ensuile des Pretas semblables a des
squelettes ambulants, qui n’avaient pour se couvrir que leur chevelure, dont le
ventre etait comme une montagne et la bouche comme le trou d’lme aiguille,
qui flambaient, flambaient fortement dans toutes leurs parties, et ne formaient
qu’une flamme de feu, se rendirent au nombre de cinq cents au lieu ou etait
Rhagavat, et quand ils y furent arrives: « Quel bonheur si une parole, (en notre
faveur) etait adressee a nos parents! Que Rhagavat nousprenne en pitie! Nous
demandons qu’une offrande soit annoncee pour nous (R) ».

La cinquieme decade de X Avaddna-cataka (4) consacree aux Pretas et a la
punition de I’avarice, de I’egoismeet de la jalousie, les decrit ainsi « Je vois
une Preti (5) semblable a un tronc embrase, nue, couverte (seulement) par sa
chevelure, avec une bouche comme le trou d’une aiguille, un ventre comme
une montagne ; elle etait en feu, tout en feu, flambait ne faisant qu‘une seule
tlamme, poussant des cris de detresse, tourmentee par la soif, eprouvant des
sensations douloureuses, aigues, cuisantes, penibles, desagreables ; a sa seule
vue les fleuves el les puits tarissent; quand le Deva envoio la pluie c’est une
|)luie de charbon et d’elincelles qui tombe sur elle, elle exhale one mauvaise
odeur, une odeur excessivement mauvaise, elle ressemble a (un tas) d’excrements,
se nourrit d’excrements, et encore a-t-elle bien de la peine a se procurer cet
(aliment). » Puis il ajouta aussitot apres : « Elle pousse des cris de detresse.
eprouve des sensations douloureuses. (Partout) on il y a un depot d’excrements,
elley accourt peniblement : « Je vois des excrements, je vais (done) manger »,
dit-elle, mais cela meme, elle ne I’obtient qu’a grand peine. Quel mal a-t-elle
fait? etc. (5) »

De tels tableaux sont bien faits pour terriber les ames simples des Annamites, et
ces citations sont reproduites etcommentees dans leurs livres religieux, dojitles
exemplaires quitraitent des fins dernieres, illustres de gravures effrayantes, sont
repandus a profusion ; il n’est done pas etonnant de les voir en perpetuel souci
du sort de leurs parent? decedes, et leurs offrandes de nonrriture aux demons
de la faim n’ont ricn qui doive surprendre, car ils apprehendenttoujours d’avoir
quelques-uns de leurs proches reduits a cette terrible condition. Les offrandes
se font siir les routes, sur les places publiques, sur les marches, ef surtout au

(I) I.e Kalpa est la duree d’un univers, il y a le petit kalpa (lieu kiep ''J'' qui dure
I6.HO0.000 ans ; le moyen kalpa (triiiig kiep di iji) (|ui dure 336.000.000 d’aiinees, et le

grand kalpa (dai kiq) ^)) qui dure 1 .344.000.000 d’anuees.

.Spence Hardy, Matmel of Budimm.

(3) Fragments extraits du Kandjour, traduils du Sanscrit par Leon I''cer. p. !2S0.

( t) Avaddna-rataka, cent legeiides (bouddiques), traduites du Sanscrit par I. eon Feer ; pp.
16:2 et suiv.

(.5) Ces demons sont des deux sexes: Preta, Preti.', 'ocr', 'review', false),
(190, '153', 'https://archive.org/download/lerituelfunerair00dumo/page/n190.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

153

croisement des chemins; on jette le plus souveni; une poignee de riz a la volee
en proferant des formules deslinees a multiplier indefiniment la quantile de
nourrilure ofterte : « Qu’un devienne dix, que dix devienne cent, que cent
devienne mille, et mille, dix mille; et que les pauvres demons affames soient
rassasies ! »

Cependant, le septieme mois de I’annee il est permis aux Pcetas de se rassa-
sier, et meme aux damnes de sortie de I’enfer. On fait a cette occasion des fetes
dans tons les temples. On prepare des tables pantagrueliquesauxquelles on convie
les affames et s’est alors une veritable orgie de victuailles a laquelle tout le
monde prend part : e’est rouvertiire des enfers.

11 est des fantomes qui erapruntent des formes malerielles pour se manifesler
aux hommes, d’autres qui sont envoyes en punition pendant un temps
determine dans des corps d’animaux, generalement des truies et des renards.
Ces derniers ont le pouvoir de prendre la forme humaine et sont im perpetuel
sujet d’apprehension pour le populaire. La forme qu’ils empruntent le plus
trequemment est celle d’une jolie fille, afin de seduire les jeunes gens et de se
faire epouser par eux.

Enfin le dernier terme de I’abjection pour les fantomes est I’etal de
Tick ^

Quand les damnes sont, apres des series indicibles de tortures, destines a une
mort nouvelle en tant qu’esprits, ils deviennent des Tick. Ce sont des fantomes
de fantomes ; les Annamites les redoutent au-dela de tons les autres, et poui''
en preserver leur demeure, ils ecrivent lenr nom sur les portes. 11s les font
intervenir egalement dans la redaction des amulettes et on pent en trouver
quelques exemples dans cedes que nous avons donnees au chapitre de I’ense-
velissement.

Nous avons expose brievement le dogme de la transmigration des ames
d’apres leur etat d’elevation ; nous avons indique I’idee que se font les purs
bouddhistes, du Nirvana qui est leur paradis etle but auquel tendent tons leurs
desirs, tous leurs efforts.

Aux temps .vediques, la vie presque exclusivement pastorale et contemplative
portait aux speculations metaphysiques. Les conferences sur les problemes
troublants du moi et du devenir n’etaient pas seulement I’apannge d’une caste
superieure, le people tout entier y prenait part; les vieillards transmettaient
aux hommes les re''sultats de leurs meditations, et ceux-ci y preparaient les
adolescents. Les reunions avaient lieu au sein des forets, loin de tout element
de distraction ; la femme et les enfants n’y etaient point admis. 11 y avait alorS
cornrne un entrainement de race vers les idees abslraites, et le Nirvana I''ut
accepte par tous comme le terme supreme du bonheur. Mais cette conception
n’etait guere de nature a satisfaire les idees rationalistes el plutot sceptif|ues
des Chinois de I’ecole confucianique ; ils exigerent un paradis plus tangible,', 'ocr', 'review', false),
(191, '154', 'https://archive.org/download/lerituelfunerair00dumo/page/n191.jpg', '154

REVUE INDO-CHINOISE

plus humain, et adopterent le Sukhavdti des bouddhistes du Nord en lui faisant
perdre son caractere transitoire (1).

Le Paradis de I’Ouest, on pliitot les frontieres du monde des felicites
supremes de /’Occident (2), comme I’appellent les Annamites d’apres les Chinois,
est devenu pour le plus grand nombre requivalent du Nirvana. G’est le « Pays
pur)) dont M. A. Reville resume ainsi la description : « On y trouve en quantile
de I’oi'', de I’argent, des piorres precieu''^es. Des eaux de cristal y coulent sur
des sables d’or, couvertes de magnifiques fleurs de lotus et longeanl des
promenades ravissantes. On y entend constamment une musique delicieuse,
trois fois par jour il y tombe une pluie de fleurs. On y voit des oiseaux superbes,
laisans, aras el aulres, qui toutes les quatre heures chanfent en choeur les
beautes de la religion et rappellent a leurs auditeurs Bouddha, Dharma et
Sangha. Les arbres et les sonnettes, en ce paradis, produisent le meme effet
quand le vent les agite. Des balustrades, des filets de sole, sept sources qui
possedent les dix qualit''^s de I’eau parfaite, c’est-a-dire qu’elles sont paisibles,
pures, fraiches, donees, agreables, legeres, suaves, calmantes, apaisantla faim
et la soil, nourrissant toutes les racines ; des pavilions a deux etages construils
en joyaux multicolores, telles sont quelques-unes des merveilles qui attendent
ceux qui y renaissent apres leur mort. II n’y entre ni peche, ni rien de mauvais.
11 n’y a qu’un sexe, le sexe masculin ; car les femmes qui ont merite d’y renaitre
dar leur devotion a .\milabha sont immediatement changees en hommes (3) ».

(1) SUKHAVATI ou le Puradis de 1’ Guest etait, dans le bouddhisme indou, un lieu de delices oil
se rendaieiil apres la mort les iimes des justes, mais dont la jouissance n’etait pas definitive
et n’interrompait |)as le eours des transmigrations. Ce paradis fut surtout popularise par

I’ecole dite du Lotus ^ supreme le bouddha Amitabha, que

les Annamites appellent A-di-da phat.

(“2) Tu>i phwo-ng cn-e Inc the gi&i
(3) A. Reville, La Religion chiuoise, p. 524.', 'ocr', 'review', false),
(192, '155', 'https://archive.org/download/lerituelfunerair00dumo/page/n192.jpg', 'LAME AUX ENTERS

Les Annamites divisent les parties inferieures de la terre en dix vastes regions
administrees chacune par iin Genie qui a le litre de roi. On appelle ces dix ge-

nies qui ont des attributions de juges les Thdp dim Vico-ng, T c’esl-a-

dire les rois des dix palais.

Lenrs statues, dans les temples^ sont ton jours adossees aux parois laterales
de la nef du sanctuaire, cinq a droile et cinq a gauche ; ces personnages vetus
de rouge et coiffes du bonnet carre sont representes assis avec gravite, a la
mode chinoise, et tiennent verticalement entre leurs mains reunies une petite
palette a sommet arrondi,

Unit des regions infernales comprennent chacune un tribunal, un cnfer prin-
cipal etdix-huit enters secondaires. Nous allons decrire succinctement chacune
des dix regions en indiquant son role, la competence de son tribunal, la nature
des penalites qui y sont appliquees (1).

PREMIERE REGION INFERNALE

Co^ir de justice presidee par le roi Tan Qiiang

G’est devant ce premier juge que sont d’abord conduiles les ames des morls ;
il possede les registres de vie, qui indiquent la date ct le termc des trans-
migrations, et il commande a une infinite de demons qui ont pour mission de
presider a la mort des etres, dont le temps de I’existence terrestre est termine,
et d’accompagner leurs ames dans leurs differents trajets.

Cette region est situee, disent les Annamites, an fond de I’Ocean, a I’Ouestdn
Oc tieuthach ^ ^ (52) ;

Des leur arrivee, les ames des justes sont, selon leur degre de purete, ren-
voyees en transmigration dans une condition superieure, ou alfranchies des
transmigrations. Les autres sont examinees, cedes dont la somme des fautes
depasse de pen la somme des merites, subissent un jugement sommaire ala suite

(t) Ces details sont traduils d’uii livre repandu a profusion, dans tons les villages annamites,
par les bonzes et par les particuliers desireux d’acqui^rir ainsi des indulgences pour la remise

partielle ou totale de leurs fautes : on I’appelle Ngoc Uch chi bdo bien ~R-
(2) Nous n’avons pu identifier le nom de 6c tieu thach ; il signifie en chinois quebpie chose
comme la roclie de V arroiement du feu, ce qui n''est pas tres comprehensible ; c’est sans doute
une simple transcriplion dans laquelle il ne faut clierclier aucun sens, car la cosmognonie
bouddhique ne nous parait indiquer nulle part un rocher de ce genre ; nous inclinons done
a croire qu’il s’agit ici d’une corruption de djambou-dwipa, (jue Ton trouve parfois trans-
crit en chinois par I’a peu pres Yan feou t/ii. C’est du Djambou-dwipa que les bouddhistes
evaluent la distance et I’orientation des enfers ; le 6c tieu Ihacli des Annamites a exarte-
nient ce meme role.', 'ocr', 'review', false),
(193, '156', 'https://archive.org/download/lerituelfunerair00dumo/page/n193.jpg', '1 5(5 REVUE INDO-CHINOISE

Fig''. 8(5. — Com'' de Justice de Tan-Quamj.

Lc Grand Jugo recompense ceux (jui recucillent el incinerent les vieux ccrits, el ipii
dislribucnl gratuitcmcnt des livros.', 'ocr', 'review', false),
(194, '157', 'https://archive.org/download/lerituelfunerair00dumo/page/n194.jpg', 'RITUEL FUNBRAIRE DES ANNAMITES

Fig, 87. — Prewitre region injernale.

L:i Teriasse dii Mii''oir ciii pase^ et la Bildiollieqiic tcndl)i''oiisc.', 'ocr', 'review', false),
(195, '158', 'https://archive.org/download/lerituelfunerair00dumo/page/n195.jpg', '138

REVUE INDO-CHINOISE

duquel elles sonl reparlies eiilre differents enfers que nous etudierons suces-
sivement ; la elles seront examinees en detail el expieront les fautes qui n’au-
ront pas ete rachetees par de bonnes actions, apres quoi elles transmigreront.

Quant aux ames des grands pecheurs, elles sont conduites au sommel d’une
haute conslruction que I’on appelle la terrasse du Miroir du passe (1) ;
la, elles se trouvent en face d’un enorme disque metallique dans lequel chacune
d’elles voit se refleler les actes les plus secrets de sa vie. Le spectre des creatures,
hoinmes on beles qui onl soulferl de leur fait, apparail pour les accuser (fig. 87) ;
aucune denegation n’est possible, c’est leur conscience meme qui s’objective et
devient visible pour tons.

Un enter preliminaire pimil les bonzes qui, par distraction ou negligence, en
I’ecitanldesprieresa I’intenlion des bienfaiteurs des temples, onl oublie des mots
ou meconnu les intonations (tig. 87).

Un I’appelle Bo kinh sa ; c’est une bibliotheque tenebreuse qui con-

ticnt tous les livres religieux. Les coupables doivent cliercher dans ces livres les
phrases qu’ils ont tronquees ou mal prononcees, les relire et les reciter des
milliers de milliers de fois, jusqu’a ce qu’ils les puissent repeter et prononcer
correctement. Ils n’ont pour tout eclairage qu’une meche fumeuse qui donne
une lumiere incertaine et tremblottante.

Ge supplice n’atteint pas ceux dont la mauvaise diction ne resulte pas de la
negligence ou de la distraction, et dont le coeur est sincerement pieux.

Le souverain de cette region recompense ceux qui, le premier jour du
deuxieme mois de chaque annee, ont pratique le jeune bouddhique en regardant
le Nord, ceux qui ont ramasse sur les voies publiques les papiers converts de
caracteres et les ont incineres pour les soustraire aux profanations, et ceux
qui, dans le but de propager les saints enseignements, ont distribue de leurs
deniers des livres de morale. Leurs ames sont conduites par un adolescent
vetu d’lme robe bleue, dans le paradis de la joie sans bornes.

DEUXIEME REGION INFERNALE

Cour de Justice presid6e par le roi So-Giang ^ ‘/T T

Cette region s’etend au sud du Oc tieu thach a la profondeur de 500 gio-
tiian * -iJ (D-

(I) Nliiet kiiih lay ^

(I) G’est-a-dire le lieu (oii I’on) corrige (la lecture des) limes saints.

(1) Gio-tudn, transcription du Sanscrit vodjana : mesure de distance- etablie sur une journee
de inarclie. Les evaluations, cliez les auteurs, varient du simple au sextuple. Les Annamites
dopnent, pour chacune des regions infernales, sa profondeur et son orientation par rapport
au uc tieu thach. Nous ne les mentionnerons plus, ce sont les inemes que cedes donnees par les
Ghinois par rapport au Djanibou-dwipa.', 'ocr', 'review', false),
(196, '159', 'https://archive.org/download/lerituelfunerair00dumo/page/n196.jpg', 'RITUEL PUNERAIRB DBS ANNAMITES

l^ig. 88. — Coui'' de Justice de So-Giamj ,

Lu Grand Juge lecoinpense les gens cliarilables et compalissanlf,', 'ocr', 'review', false),
(197, '160', 'https://archive.org/download/lerituelfunerair00dumo/page/n197.jpg', '160

REVUE INDO-CHINOISE

Fig. S11. — ■ Deuxieme region infernale.

Siipplices tie In castration et ilii char tie feii. — Enfer do glace.', 'ocr', 'review', false),
(198, '161', 'https://archive.org/download/lerituelfunerair00dumo/page/n198.jpg', 'RITUEL PUNERAIRE DES ANNAMITES

161

Elle comprend iin grand Enfer qui s’appelle Hoat dai dia nguc
et seize petits qui sent les suivants ;

1° Hdc van enfer du niiage noir.

2“ Phan xi ne ^ ^ enfer d’excrements et d’immondices.

3° Nguxoa enfer des cinq diables Ra-soua.

40 Co- ngd ^ — de la famine.

50 Thieu khdt — de la soif et du feu.

(jo Nung huyet — de riiemorragie. ^

7° Niidt dung hu — — de la chaudiere de cuivre.

8° Ba dong hu ^ ijij — des nombreuses chaudieres de cuivre.

9° ThiU khdi — de la lance de fer.

lOo Man lic-o-ng jllil ■§, — de la mesure de Man (i).

11° Ke — du Coq. (des poules et des coqs y torlurent les damnes a coups
de bee).

12o Hoi hd j7< — du lleuve de cendres.

130 CImo-c tiel ^ — du depecage.

14° Kihn diep — des lames d’epee.

15° Ho lang — des renards et des loups.

16° Han bang ^ — de la glace.

Ceux qui persecutent les hommes et les femmes pour les faire entrer en
religion ; ceux qui derobent les enfants pour les vendre; qui ecrivent des
lettres anonymes diffamaloires ; les medecins et les pliarmaciens rapaces et
ignoranls qui se trompenl dans leurs prescriptions et dans la confection
de leurs remedes ; les maitres qui ne permettent pas a leurs servantes de se
marier ; les entremetteuses qui trompent leurs clients sur I’age des fiances,
sur les defauts du gar^on ou de la fille sont, apres leur mort, punis dans ces
enfers.

Y sont egalement envoyes ceux qui se sont livres a des actes centre nature,
soit du superieur a I’inferieur, soit de finferieur au superieur. — Ceux qui ont
eu commerce avec des veuves, avec des femmes mariees ; ils y subissent la pei-
ne de la castration. Les mandarins prevaricateurs y sont promenes dans une
voiture de feu. Le dernier de ces lieux de supplice est un petit enfer froid dans
lequel on fait geler ceux qui regoivent et gardent I’argent qu’on leur donne
par erreur ; ceux qui derobent des velements et ceux qui commettent des in-
delicalesses dans la gestion des biens d’autrui.

(1) Man W (en chinois p’in) elait lenom d’une petite principaute dans le Suddu Chen-si,
onze ou douze siecles avant J.-C. Lu-ong est une mesure de capacite pour les graines, une
sorte deboisseau. Le boisseau de Man etait un etalon de mesure. Let oujet sert d''mstrument
de supplice dans le dixieme petit enfer de la deuxieme region infernale.

Rtlttcl funeraire 11', 'ocr', 'review', false),
(199, '162', 'https://archive.org/download/lerituelfunerair00dumo/page/n199.jpg', '162

REVUE INDO-CHINOISE

Ceux qui aimenl )es creatures, qui evitent de tuer inutilement, qui instrui-
sent les enfants, qui prolegenl les insectes, qui font des aumones d’argent ou
de nourriture, qui donnenl des cercueils pour inhumer les pauvres, qui copient
ou font imprimerle livre de I’Enfer pour le repandre aulour d’eux dans un but
de pieuse propagande, sont distingues des autres et envoyes sans delai dans la
dixieme Region infernale qui est celle de la transmigration.

Ceux qui, le 1<=>’ jour du 3® mois de chaque annee, ont pris la resolution
d’epargner la vie des animaux et n’onl pas faibli, eviteront les enfers de celte
deuxieme region.

Ceux qui auront distribue gratuitement aux pauvres des vivres et des me-
dicaments seront recompenses par le Grand Juge de cette Cour, qui les renverra
de suite en transmigration dans une condition superieure.

TROISIEME REGION INFERNALE

Cow de Justice p^esidee far le roi Tong-Be

Elle comprend le grand enfer Hdc tha''ug ^ ou de la corde noire, et seize
petits qui sont :

1o Ham mo ^ |^, enfer du sel.

2“ Ma hoan gia mwu 1^11 ^ ^11 0., enfer de la cangue a corde de chanvre.

3o Xuyen can — du percement des tendons.

4° Bong thiet lodt kien mmtm, — on Ton coupe les levres avec le
cuivre et le fer.

5° Lodt chi mm, — ou Ton coupe la graisse.

6° Kiein te tdm can • — oil Ton broie le coeur et Ton coupe

le foie.

7° Khong nhdn^^ ip;, — oil I’on creve les yeux.

8® San enleve la peau.

9° Ngogt tuc ^11 — oil I’on coupe les pieds.

lO® Bat Ihu cw&c gidp — oil Ton arrache les ongles.

ii" Hap huyH ^ — oii Ton boit du sang.

12° Bao dieu , — de la suspension par les pieds.

13“ Phdnngu — oil I’on tranche les articulations.

14“ Thur khue ^ — de la torture par les vers et les inseCtes.

15° Rich tat ^ — ou Ton brise les genoux.

16° Bao tim /C^, — oil Ton arrache le coeur.

Sont punis dans ces enfers ;

Les fonctionnaires ingrats et traitres ; les etudiants et les gens du peuple qui
no reconnaissent pas les bienfaits de la terre et de I’eau ; les epouses et les', 'ocr', 'review', false),
(200, '163', 'https://archive.org/download/lerituelfunerair00dumo/page/n200.jpg', 'RITUEL FUNBRAIRE DBS ANNAMITES

163

Fig. 90, — Cour de Justice de T6ng-Df.

Lo Grand .’ngo rt''romponsp renx r|ui. do lonvs derniors ont rnnstruit dosrntdos e do.= pnnt:^', 'ocr', 'review', false),
(201, '164', 'https://archive.org/download/lerituelfunerair00dumo/page/n201.jpg', '1G4

RKATO5 INDO-CHINOISE

Fi;,''. ''Jl. — Troisieme 7''^gion iiifernale.

Sii|i|iliics clii liiiiv, dos Mt''i Ill''S, do la cliaiulidi''o do diiv o, do rdvenlivnu nt, dii dcpccairc.
Eiifor lies fonnues adidldros,', 'ocr', 'review', false),
(202, '165', 'https://archive.org/download/lerituelfunerair00dumo/page/n202.jpg', 'RITUEL FUNBRAIRE DES ANNAMITES

1(15

concubines ingrates envers leurmari ; les domestiques ingrats envers leurs mai-
tres ; Theritier qiii ne songe qii’a joiiir de la succession et qui neglige le cube
de I’encens et dii feu ; les soldats insoumis ; les marchands ingrats envers leurs
commanditaires ; les prisonniers fugitifs ; les deportes evades ; ceux qui trans-
gressent les lois du vent et de I’eau (''ll et contrarient les influences occultes
autour des sepultures ; ceux qui violent la fosse ; qui derobent les ossements ;
qui deplaceut les cercueils ; qui niv(Ment les tombeaux ; les fermiers qui ne
payent pas leur proprietaire ; les violateurs de la loi ; les fauteurs de revoltes,
de discordes et de proces; les faussaires en ecritures et en cachets ; ceux qui
suscitent des querelles entre epoux ; les creanciers qui nient le remboursement
de la dette.

Ils y sont devores par des tigres, perces a coups de ffeches, eventres, promenes
enchaines a une colonne de bronze incandescent. Les femmes adul teres sont
conpees en petits morceaux (fig. 91).

Les genereux bienfaiteurs de la chose publiqiie, ceux qui ont donne leur
fortune pour la construction de routes, de digues, de canaux, de ponts (fig. 00),
sont recompenses par le Grand .luge de cette Cour, qui les cnvoie en trans-
migration dans une condition superieure.

QUATRIEME REGION INFERNALE

Cour de Justice presidee par le roi Ngu Qiian ^ T

S’etend a I’Est du (3c thieu thach et comprend le grand cnfcr do IIo’p
ou de la Reunion, et seize petits qui sont :

1° Thac tri ^ ^ , enfer de I’etang d’eau bouillante.

2“ Vu luyen true tieni ^ — on I’on doit se tenir debout sur

des tables de fer rouge et des pointes de bambou.

.S° Phi thang niiothu — on Ton doit plonger scs mains dans

I’eau bouillante.

4° Chieb-ng hong Iwu dick — de la pourriture de la main.

5“ Doan can dich cot — on Ton hache la chair et fend les os.

6” Yen kien loat hi — on Ton coupe les epaules et la pcau

du corps.

7o Doan phu — ou I’on dechire la peau.

8° Ton phonn lll^, — de I’empalcment.

9o Tliiet y — du vetement de fer.

10° Moc thach, tho ngoa dp — de I’ccrasemcnt sous le hois,

la pierce, la terre et la brique.

(1) Le phong thug; nous en avons parte an chapitre de la geomancie.', 'ocr', 'review', false),
(203, '166', 'https://archive.org/download/lerituelfunerair00dumo/page/n203.jpg', '16(3

REVUE INDO-CHINOISE

£;

s

Fi^''. 95. — Cour de Justice de Ngxi-Quan.

Le Grand Jui^c rcconi[»cusc ceux qui oiil domic dos ccrcucils aux malli iircirx

if', 'ocr', 'review', false),
(204, '167', 'https://archive.org/download/lerituelfunerair00dumo/page/n204.jpg', 'RITUKL FUNERAIRE DES ANNAMITES

U''.^h

Fig. !i;!. — Quatrieme region infernale
Siipplkcs ill! liroicMiieiit, ile la suspension et de la cangne. — Enlei''des suicides', 'ocr', 'review', false),
(205, '168', 'https://archive.org/download/lerituelfunerair00dumo/page/n205.jpg', '168

REVUE INDO-CHINOISE

11 <5 Luc nhan — on Ton creve les yeux.

12o Phi hoi tae hhdu , — de l-i boiiche remplie de cendre.

13° 0^''an dwo-c — de I’empoisonnement.

14“ Du dgu hogt diet — on le sol est garni de haricots huiles,

15o Thick chuy^\]^, — de la perforation de la bouche.

16° Todi thgch mai than , — oil Ton est enfoni sous les pierres.

Ceux qni ont vendii a faux poids y sont accroches a une balance par la co-
lonne vertebrale. Les faux-raonnayeiirs et les iisuriersysont exposes, la cangne an
cou, a un soleil ardent. Ceux qui amidonnent trop fortement les etoffes afin de
les faire paraitre plus fortes et plus lonrdes y sont piles sous un pilon a paddy.

Sont encore passibles des peines de ces enters : ceux qui, dans les endroits
publics, ne s’elTacent pas devant leurs superieurs, les vieillards, les malades et
les faibles ; ceux qui, subrepticement, privent de leur benefice les petils mar-
chands; ceux qui retardent la delivrance des lettres ; ceux qui volent des bri-
ques et des pierres sur la voie publique ; ceux qui derobent pendant la nuit
I’huile deslampes publiques; ceux qui nerefrenent pas leurs mauvais instincts;
les riches qui sont sans compassion pour les vieillards et pour les pauvres :
ceux qni empnmtent et refusent de preter ; ceux qui possedent la pierre a gue-
rir et refusent de la preter aux malades ; ceux qui gardent le secret de medica-
ments utiles ; ceux qui placent sur la voie publique des debris coupants ou se
blessent les passants; qui laissent leur betail polluer les chemins ; qui, par pa-
resse, laissent leurs cultures en fricbe ; qui causent des depredations aux
clotures d’autrui ; qui usent de sortilege pour nuire aux autres ; qui pro-
ferent des maledictions.

Ils subiront d’abord les tourmenfs du grand enter Hop-dai, puis, successi-
vement ceux des seize petits enters. Ils seront ensuite (raduits devant le grand
juge de la cinquieme re''gion infernale, qui examinera leur degre d’expiation.

La quatrieme region comprend encore un endroit special pour les suicides,
on I’appelle la ville de TJong-tw

li’homme, disent les bonzes annamites, est cree par le Ciel et la Terre ; il est
nourri par ses parents dont le merite est immense, et il dolt conserver sa vie
pour reconnoitre les dons inestimables qu’il a recus. Le suicide n’est permis
que lorsqu’il est determine par I’esprit de sacrifice, comme ceux qni se tuent
par fidelite au prince, par amour filial, par devouement humanitaire, par
affection conjugale ou fraternelle. Ces suicides sont des actes meritoires qui
conferent la sanctification. Mais ceux qui, avant d’avoir reconnu les quatre
bienfaits (11, pour des motifs futiles, par lachete, ou bien dans le but d’en-

(1) La namance , la nourriture, levetement, V education •, ce sont les quatre bienfaits que
I’on a regus de ses parents, dont on doit leur etre reconnaissant, et qu’on a le devoir d’ac-
quitter envers sa propre posterite.', 'ocr', 'review', false),
(206, '169', 'https://archive.org/download/lerituelfunerair00dumo/page/n206.jpg', 'RITfTEL FUNERAIRE DES ANNAMITES

169

trainer la mine des autres(i) se poignardent, se pendent, s’empoisonnent ou
se noient, sent, apres leur mort, entraines dans I’enfer expiatoire des suicides
par M6n-ldo (H).

Leur supplies consiste a recommencer leur suicide, dans la meme forme,
avec les memes souffrances physiques et les memes angoisses morales, cha-
quefois que la date quotidienne ramene les signes cycliques Tudt ei Ho-i. La
duree de la peine est, selon la gravite de la faute, de soixante-dix jours, de
un an ou de deux ans. Ils sont ensuite ramenes sur la terre et contraints de
demeurer a I’endroit meme oii ils se sont donnes la mort; ils assistent, spec-
tateurs invisible''s^ aux consequences de leur crime et ne peuvent, jusqu’au
jour de leur delivrance, profiter des prieres et des offrandes a leur intention.

Quand ils ont expie leur suicide, ils sont reconduits au tribunal de la
deuxieme region infernale, quiles condamne a d’autres peines pour les fautes
de leurs existence. Les fautes des suicides, comme celles des meurtriers, sont
expiees dans Fenfer A-ti

Geux qui ont recueilli les moribonds ; qui ont inhume de leur deniers les
miserables qui meurent sur les chemins ; qui ont donne des cercueilsaux pau-
vres, sont recompenses par le Grand Juge de cette Cour, qui les envoie en trans-
migration dans une condition superieure.

CINQUIEME REGION INFERNALE

Coiir de Justice presidee par le roi Diem La IS

Ce personnage etait autrefois grand juge de la premiere Cour, mais
FEmpereur celeste (Indra) le trouva trop clement pareeque, mu par la com-
passion, il avail renvoye avant la fin de leur peine plusieurs damnes en
transmigration, afm de leur donner le moyen de se racheter.

II comprend le grand enfer khiki hodn #4 ou des gemissements, et
les seize petits enters suivants :

1° Cdt thu hat Mnh qui than, sai nghi hmi v6 nhdn qua hdowng dang tdm

#) ® T'': «: m ^ ^ ft) *

Ou Fon arrache le coeur de ceux qui n’ont pas respecte les Genies et de
ceux qui n’ont pas cru a la recompense selon les actes.

(1) Dans certains cas clesesperes, oil ils ne peuvent obtenir ni justice ni vengeance, les An-
namites se suicident a la porte de leur ennemi dont la reputation est perdue de ce fait, et
qui est meme defere aux tribunaux pour rendre compte des agissements qui ont pousse la
victime au suicide. II en est d’autres aussi qui, atlbles par la baine, se tuent a la porte d’au-
trui dans le seulbutdelui faire du tort.

(2) Mon-tao est un des noms du Genie de la cuisine.', 'ocr', 'review', false),
(207, '170', 'https://archive.org/download/lerituelfunerair00dumo/page/n207.jpg', '\¥~-

170

REVUE INDO-CHI NOISE

Fi". 94. — Cuur de Justice tie OUm-La.

Lc G''iiiul Ju"c recompense ceux qui onl nourri Ics aflames.', 'ocr', 'review', false),
(208, '171', 'https://archive.org/download/lerituelfunerair00dumo/page/n208.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

Fig-. 95. — Cinquieme region infernale.

La Tci''rasso Jc Vong-llii''o’iig'', — Suiiplices dii luu''lioir, ct do coux (jui oid gasiiillu
dus aliiiieiils', 'ocr', 'review', false),
(209, '172', 'https://archive.org/download/lerituelfunerair00dumo/page/n209.jpg', '17-2

REVUE INDO-CHINOISE

2o Cat thuxdt hai sink minh clanq tdm%\ Kt ^ W ^ ^

Ou I’on arrache le cffiiir de ceiix qni ont fne des creature?.

3° Cat thu thien ngiiyen vi hochi chip dc tien hanh dang idni W''l 3^? ^ W

^ ^ ^ ^

Od I’on arrache le coeur de ccnx qui ont persevere dans le mal, en depit de
leurs bonnes resolutions.

4o Cat thu td thucit hoi mdu vong twang t''^cing ftinh dang tdm W’l

Oil Ton arrache le coeur de ceux qui ont cru au?:mcnter leur lonp:evite par
des pratiques nuisible? a autrni.

5° Cat thu hhi thien pha dccto hi ho''ai Iw hannhan tha hat tuctw vong dang

tdm w»l W ^ ‘[fi M ''P 5(^/. ‘}U AH, ^ li''^ —

On Ton arrache le coeur de ceux qni ont aime le mal et hai’ le bien, ont rendu
le mal pour le hien et ont desire la mort d’autrui.

fio Cdt thu he hien ri hoa dang tdm ^ ^ ^ Hill ^ i^.

Oil I’on arrache le coeur des calomniateurs.

7° Cdt thu nam tw cic’&ng do gian dam phu nw tham luijen khuc tong
hwu vd mwu hcii dang tdm JK ^ ^ W ^

# ^ ^ ^ — Oil Ton arrache le coeur des p^arcons qui

complotent de violer les filles, etdes femmes ou des filles qiiisuivent les garcons
avec des pensees de liixure.

8o Cdt thu ton nhdn lo-i ky dang tdm W*! ^ ^

Oil Ton arrache le coeur de ceux qui riiinent autrni pour en tirer avantage.

00 Cdt thu kien Ian vat ro hodn cap sink tw dang tdm ^i| ^ Hi

''CfO. — Oil Ton arrache le coeur des avares qui refnsent
d’a''sister le prochain dans la vie ou dans la mort.

10° Cat thu than dgo mnoi Igi dang tdm ^ iun F|ilc ^ ^

Oil Ton arrache le coeur des voleurs et des mauvais dr''biteurs.

1 1o Cdt thu vong dm hdo odn dang tdm >r •

Oil Ton arrache le emur des ingrals et des vindicatifs.

12“ Cdt thu ngdn doc qidoton ky savi nang hai dang tdm W''l ITV ^

— Oil Ton arrache le coeur de ceux qui,
mechamment, suscitent des proces chez leurs voisins pour sauver leur propre
culpabilite.

13“ Cat thu du hien hogc chung dang tdm W''J IK ^ ^ ^

tCj''. — Oil Ton arrache le coeur des fourbes.

] do Cat thu do thdng hieu ddu khien lien dnyen lug (tang tdm HIWRS

iVj''. — Oil Ton arrache le coeur de ceux qui

abusent de leur force pour opprimer les autres.', 'ocr', 'review', false),
(210, '173', 'https://archive.org/download/lerituelfunerair00dumo/page/n210.jpg', 'RITUEL FUNERAIRE DI'']S . ANNAMITES

173

15° Cat lliu tat th.ien hang him dang lam ^ij ^ ^ ^

- On r on arrache le coeur de celiii qui hail les gens de bien, et qui se
raoque des sages

16. — Cal thu chap me bal cai ctien dao thipki dang tdm f ''] JR ft ii

lO.

Oil Ton arraclie le cieiir dc ceux qui, par enlelemeni, persistent dans
I’crreur et le mensonge.

Les incrednles qui nient le Karma; ceux qui ont entrave aulrui dans la prati-
que dll bien ; ceux qui ont biaile de bons livres. Ceux qui mangent de bail et dc
I’oignon pendant les ceremonies du culte des Genies de rOursc du Nord ; ceux
qui colportent des calomnies ; les incendiaires de maisons d’habitation et da
forets; ceux qui font disparaitre les traces de sepulture; qui s’emparent des
chemins publics et des terrains communaux ; qui comblent les puits oil obs-
truent les cours d’eau. Ceux qui, par inadvertance, tuent leur prochain d’une lle-
che ou d’un coup de fusil; qui excitent les faibles et les infirmes a se battre ; qui
lancent par dessus les clotures, des briques ou des pierres pour blesser les hommes
011 les animaux, et qui laissenf a dessein sur sol des cadavres de serpents
venimeux (1). Ceux qui retiennent des oiseaux en cage, qui arretent les cours
d’eau et empoisonnent lespoissons; tons ces coupables sont, apres leur mort,
conduits sur la terrasse de Vong-hiro*ng ou ils sont mis en presence des maux
causfe par leurs fautes, etde leurs consequences dansl’avenir.

11s sont ensLiite plonges dans I’enfer Khieu-hoan ou leur coeur est arraclie et
broye, puis ils renaissent etvont subir la serie des tourments des seize petits
enfers. La fig. 95 represente la terrasse de Vong-htro’ng; au pied de cet edifice,
im damne est hache en morceaux par deux demons. La seconde partie represente
le supplice de ceux qui ont laisse perdre des aliments, ou qui ont manque de
respect envers les dons de la terre en marcbant sur des grains de riz avec leurs
cliaussures ; transformes en animaux domestiques, ils sont condamnes a ne
manger que du riz qu’on leur jette par terre, et qu’ils peiivent difficilement
saisir avec leurs levres.

Diem-La, le Grand Jiige de cette Cour, recompense ceux qui, pendant leur
vie, ont fait I’aumone et ont distribue gratuitement du riz aux alfames dans
les temps de disette. II les envoie en transmigration dans une condition
superieure.

Ce Grand Juge adresse aux damnes de son enfer des exhortations qui sont con-
signees dans le livre iVl7pc-/^cA; Elies paraisseiit repondre a des supplications
qui liii sont adressees par les ames, dans le but de se faire renvoyer en transmi-
gration avant I’expiation de leurs fautes :

(1) Les Annamites croient quecelui qui se blesse en marcbant sur des ossements de serpent
venimeux contracte la lepre.', 'ocr', 'review', false),
(211, '174', 'https://archive.org/download/lerituelfunerair00dumo/page/n211.jpg', '174

RF.VUE INDO-CHINOISE

« Vous diles tons, le''ur dil-il, qiie la mort. vous a surpris au moment ou voiis
alliez mellre a execution (I’excellentes resolutions, etquevous avezele ainsi em-
peches de vous convert ir !

(( Les uns ajoutent: Nous avons entrepris de reparer des temples, de cons-
truire des pouts, de faire des routes, de creuser des canaux et des puits,et ces
travaux n''ont pa etre termines. Et d’autrcs reprennent : Nous ecrivions des
tivres de morale qui out ete iuterrompus ! On bien encore : iVows avions com-
uieuce de mettre en liberie un grand nomhre d''animaux; nous avions V in-
tention de nourrir nos parents dans leur vieillesse et de les inhumer pieuse.
nient, nous aurions pu ainsi racheler noserreurs, mais nous sommes marts
trap jeunes. Ou bien encore : Nous avions pris la resolution de nous faire
religieux.

(( Et vous vous appuyez sur ces intentions pour demander a transmigrer avant
la tin de voire expiation, mais e’esten vain.Je me suis autrefois laisse attendrir,
alors que je gouvernais la premiere region infernale, et j’ai renvoye sur la terre
des damnes qui demandaient a se repentir et a expier par une transmigra-
tion. J’en ai ete puni.

(( Vous venez devant inoi, apres avoir subi les epreuves des enfers precedents;
encore que vos fautes ne soient pas des plus graves, votre cadavre est cepen-
dant depuis longtemps putrefie ; vous ne pouvez le reprendre, et pour transmi-
grer vous devez accomplir le cycle des epreuves et des expiations.

c( Quand le bateau est au milieu du tleuve ce n’est pas le moment de le reparer
et de le calfater. Vous avez vu le rellet de vos consciences dans le Miroir du
passe, vos merites n’on pas egale vos fautes et vous devez expier. Celui qui est
entre dans la voie tenebreuse, comment, avant de I’avoir parcourue toute entiere,
pourrait-il y echapper pour revenir sur la terre. S’il en etait ainsi, il n’y aurait
ni un juste sur la terre ni un damne dans les enfers qui ne fut mecontent, et
on ne pourrait generaliser cette faveur qu’en supprimant I’expiation.

« Gessez de vous plaindre, et souvenez-vous que la transmigration est le seul
moyen que vous ayez de racheter vos fautes et de progresser dans la voie lumi-
neuse. 11 depend de vous de ne plus revenir dans I’enfer des gemissements ».

La terrasse de Vong-hiro’ng est situee aux confms de ces enfers-; elle est haute
de quarante-cinq tmo-ng, vaste de quatre-vingt-un li, on y accede par soixante-
trois degres. Elle est orientee d’apres les quatre points cardinaux et presente
sa face principale au Sud ; une muraille de couteaux I’entoure et ses construc-
tions sont faites de glaives aceres.

Les coupables font I’ascension de cette haute terrasse ; leurs yeux sont ecar-
quilles (1) sans qu’ils puissent les former, afin que rien ne leur echappe de ce
qui se passe autour d’eux ; les larmes inondent leur visage. Arrives au.sommet, ils

( I ) @ 0^'' 0^', 'ocr', 'review', false),
(212, '175', 'https://archive.org/download/lerituelfunerair00dumo/page/n212.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

175

voient et entendent tout ce qiii se passe dans leur maison ; leurs heritiers se
rejouissent de leur mort ; leurs dernieres volontes ne sont pas accomplies ;
leur veuve s’est remariee ; leurs enfants sont devenus mediants et pervers; leurs
biens sontdilapides; leurs terres appartiennent a d’autres. Par suite dudesordre
de leurs livres d’affaires il est impossible de separer I’argent qui leur est du de
celui qu’ils doivent ; une seule page embrouillee modifie mille affaires ; trois
gendations de parents maudissent leur memoire. Ils voient la legerete des sen-
timents, la fragilite des affedions. Combien sont rares ceux qui songent encore
aux vieux liens d’amitie, et nombreux ceux qui, appuyes au cercueil avec des
signes de douleur, pour un plenr apparent ont trois sourires caches !

D’autres voient leur fils recevoir des chatiments publics, et leur succession
perdue. Leur maison est souillee, les veuves, les filles se prostituent; leurs
parents et descendants meurent prematurement par le fer, le feu, I’eau, la
guerre. Rdultats terrifiant de leurs fautes terrestres dont la succession, qui leur
apparait d’un seul coup, n’est que le commencement du chatiment 1

SIXIEME REGION INFERNALE

Cour de Justice presidee par le roi Bien-thanh T* ^ i

Comprend un grand enter, le Bai kldeu hodn dai dia nguc
ou des sanglots, et seize petits qui sont :

10 Thwd’ng qui thiU sa

Ou I’on est toujours agenouille dans du sable de for.

2° Xi ne tdm than mvtm^

Oul''on a le corps pollue d’une boue d’excremenls.

.3° Ma thoi lieu huyet

Ou le sang jaillit sous les coups et les frottements.

4“ Kiem chug ham chdm •

Ou Ton a les Idres torturees et la bouche remplie d’aiguilles.

5® Cat than thu giao

Ou les organes sexuels sont coupes et mangds par les rats.

6° Cwc vong hodng todn

Ou Pon est enferme dans un filet et mange par les vers.

7® Xdc dao nhuc tw&ng

011 les liquides sortent du corps par ecrasement des chairs.

8® List bi ki loi

Ou la peau du corps est arrachee.

9® Ham hoa he hdu mkmm-

Ou I’on est etrangle, la bouche pleine de feu.', 'ocr', 'review', false),
(213, '176', 'https://archive.org/download/lerituelfunerair00dumo/page/n213.jpg', '176

REVUE INDO-CHINOISE

Fig. yO. — Cour de Justice de BUn-Thanh,

Le Gi''aml Jiige recumpcnse les constructcurs ct Ics bienfalteurs ties Icmples.', 'ocr', 'review', false),
(214, '177', 'https://archive.org/download/lerituelfunerair00dumo/page/n214.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

177

Kig. 97. — SixUwe region infernale.
Siippiires dll depegagp, dii crucifienipnl et de la sde.

I2i

Hi fuel fmernirp', 'ocr', 'review', false),
(215, '178', 'https://archive.org/download/lerituelfunerair00dumo/page/n215.jpg', 'RKvri.; i\i)0-ci;ix()isi-;

]7.s

10“ Tany boa be hong

()ri Ton esl brule sur iin feu de bois de murier.

li" P/ian (in

Oil les canaux sent remplis d’excrements.

I ■2” Ngxm dieu md tdo

On Ton esl encorne par les baffles et mordu pai'' les chevaux.

1;3o Phi khich

Oil Ton vous remplit de petils clous toutes les ouvertures du corps.

14-0 Hong dan Ihoat xdc mwmwt-

Oil I’on vous brise la tele etTon vous arrache la peau.

15° Yen chdm

Oil I’on esl coupe en deux.

10“ Bdc bi tuyen each

Oil Ton vous lacere el dechire la peau.

Geux qui maudissenl le Ciel et la Terre, qui ineconnaissenl I’imporlance dii
vein, dll lonnerre, de la chaleur, du froid, dii beau temps et de la pliiie. Geux
qui repandenl leur urine ou des larmes dans la direction du Nord. Geux qui
derobenl les statues des Saints et des Genies, les bijoux et les images qui sonl
enfermes dans le corps des statues; qui enlevent les vetements honorifiques des
Saints el des Genies; qui invoquent sans motifs les noms des Bouddbas el des
Bodbisatlvas; qui conservent des ouvrages licencieux et ne les brulent pas; qui
ne respecteni pas les papiers imprimes; qui maculent les livres canoniques;
qui detruisent les Iraites de morale; qui salissent les meubles, les ustensiles et
les livres en y ecrivant leurs noms ou loute autre chose; qui placent des objets
malpropres devant les saintes statues et qui ofFrenl des presents indignes sur
les autels; qui mangent de la chair de buffle et de chien; qui revetent des
vetements brodes de dragons et de phenix. Tons ces coupables, juges par le
roi, sont tout d’abord plonges dans le grand enfer des Sanglots; ils epuisent
ensuite les tourments des seize petits enters de la sixieme region, apres quoi
ils comparaissenl devant la Gour de justice de la septieme region pour subir
un nouvel examen.

La fig. 97 represente, parmi les tourments des enters de la sixieme region,
le supplice de la scie et celui du crucifiement. G’est dans ce lieu que fut
jadis puni le roi des Dragons (Long Vu-o-ng qui est le Genie de la pluie.

Ayant ete accuse devant I’Empereur celeste de distribuer a tort et a travers la
pluie et les orages, il fut condamne a etre decapite, et le Gontroleur des elements
executa la sentence, ce qui eut pour resultat de lui faire perdre sa qualite de
dragon, et non la vie puisqu’il elait immorlel.

La tele avail ete remise au roi de la sixieme region infernale, pres de qui le', 'ocr', 'review', false),
(216, '179', 'https://archive.org/download/lerituelfunerair00dumo/page/n216.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

179

pauvre Genie dut aller s’humilier. Le Grand Juge lui rendit sa tele, mais seulo-
ment apres lui avoir fait subir toutes les epreiives de ses enters (i).

Le roi Bien-Thanh recompense les constructeurs et les bienfaiteurs des tem-
ples (fig. 96) ainsi que ceux qui, les quatorzierae et quinzieme jours du cin-
quiemc mois, et dixieme jour du dixieme mois, se sont abstenus de s’approcher
de leur femme et ont exliorle les autres a les imiter; il les renvoie sur la terre
en transmigration dans une condition superieure.

SEPTIEME REGION INFERNALE

Cour de Justice presides par le roi Thai-som #ii|i

Comprend le grand enfer de Nh$t nm de laChaleur et de la

Tristesse, et seize petits qui sont :

I® Chiiy nuc tie thon ^iM^

Oii I’on vous ecrase le nez et vous en fait boire le sang.

2“ Niem thodi hoa hwc khanh

On I’on repoit des coups de batons sur les cuisses, et on I’on est roll dans un
four.

3® Liet hung

Ou I’on vous ouvre la poitrine.

4° Nha thoa ngoan phdt

Oil VOS cheveux sont coupes avec desfaulx.

5“ Khuyin giao hinh cot

Oil Ton a les femurs manges par les chiens.

6° Binh thach tdn than

Ou Ton porte, accroupi, une pierre sur la tete.

7° Bau dinh khai ngach
Oil Ton vous brise la tete.

8o A6 thong cm don

Ou Ton souffre de briilures et de la morsure des chiens.

(i) Ceci est une histoire chinoise. Les Annamites en racontent une autre tiree certainemenL
de celle-ci : « Deux fils du roi des dragons, dispensateur de la pluie, avaient ete places par leur
pere dans I’ecole du grand Si Nhiep {Si Nhip ou Ngan Oai). Or, la campagne souffrait d’uiie
secheresse desolante, et la famine etait certaine s’il ne pleuvait pas a bref delai ; Les jeunes
dragons, en presence de celte detresse et vaincus par les prieres de leurs caniarades, con-
sentirent a faire pleuvoir. A I’insu de leur pere ils ouvrirent une des ecluses celestes et la
contree fut inondee d’une pluie bienfaisante. En punition de cette faute, ils furent decapites
par ordre de I’Empereur celeste et leurs tetes tomberent a Tien-Liet, dans la province de
llac-ninh, oil on leur eleva un temple qui existe encore. — Si Nhiep, apres avoir regne, fut
un des premiers educateurs cliinois au Tonkin, il vivait au siecle de notre lU’e.', 'ocr', 'review', false),
(217, '180', 'https://archive.org/download/lerituelfunerair00dumo/page/n217.jpg', 'Fi|4. — <^our (le Justice dc Thai-so''n

l.e liriml rcroni|)(MiSL* ueux qui doimcnl a muti^or la cliair il(* leiir liras u Icurs part^nls inalade-j.', 'ocr', 'review', false),
(218, '181', 'https://archive.org/download/lerituelfunerair00dumo/page/n218.jpg', 'RITUEL ^ FUNERAIRE DES A>JNAMITES

1^1

Fig. 99. — Septiime region infernale

Supplices de I’liuile bouillaiilc, du feu, de raiTachenieul dc la languc cl de la iiiorsurc des cliicns.', 'ocr', 'review', false),
(219, '182', 'https://archive.org/download/lerituelfunerair00dumo/page/n219.jpg', '18^

REVUE INDO-CHINOISE

9“ Le bi dm da

Oil I’on est foule aux piedspar les pores apres avoir eu la peau arrachee.

10''" Tlioan can ngoc thwmig ha trdc giao

Oil I’on esl la proie des dents et du bee des blaireaux, des pies et des eehas-
siers.

11° Bieu gidp

Oil Ton est torture dans des paniers en bambous.

12'' Bat thiet xuyen tai

oil Ton vous arraehe la langue et vous perf''ore les joues.

13a Trwu trdng

Oil I’on vous arraehe les entrailles.

14° t oa dap hoan

Oil Ton est foule aux pieds, par des mules et mordu par des blaireaux.

1 5° Lac thu chi

Oil Ton a les doigts rotis.

Ui''’ Du hu con phanh

Oil Ton est plonge dans I’huile bouillante.

Ceux qui, pour faire des philtres, ineinerent des aliments auxquels ils ineor-
porent du sang menslruel, ou des fragments du nombril d’un nouveau ne (1), ou
d’un plaeenta (2). Ceux qui, dans le meme but, ineinerent et pulverisent les
os des morts. Ceux qui ineorporent de la ehair humaine aux pMes qu’ils
vendent sur le marehe (3). Ceux qui provoquent la diseorde entre parents eou-
sanguins ; qui tratiquent de leur bru ; qui ne surveillent pas leurs femmes et
qui noient leurs lilies (4), ou qui, indistinctement , tuent leurs enfants.

Hong duyen; amlao.

Nlion bao,

Ces philtres et ces anmlettes sont i’oeuvre des niagiciens qui se livrent aux prati(|ues caba-
listiques dans le plus grand mystere, a cause des lois. 11s paraissent tirer, de certains residus
ou excretats du corps humain, le meme parti que Paracelse et Van-Helmont tiraient de la
mumie. 11s croient que des particules vitales restent attachees a la matiere et qu’il est possible,
par leur intermediaire, d’inlluencer le corps et I’esprit des gens. Ces precedes viennent pour la
plupart des Cliiuois, et cependant d’aucuns paraissent appartenir en propre a la race annamite.

Les philtres de salive de femme, pour asservir les liotnmes, sont experimentes par toutes les
femmes annamites sur leurs amants fran^ais, et elles y ont une confiance affirmee, dit-on, par des
exemples, Les sorciers et les envouteurs annamites ont tout un arsenal de precedes etranges
dont beaucoup sont repugnants ; mais les Chinois les surpassent en liorreurs. Nous avons,
dans Tile de Hainan, acquis la certitude que des medecins chinois faisaient manger du pla-
centa a leurs malades atteints de tuberculose pulmonaire.

(3) Cette phrase tout entiere est chinoise et ne rapporte nullement une coutume annamite :
nous rappelons ijue le livre que nous interpretons ici est d’origine chinoise.

(4) L’infanticide est un fait d’une insigne rarete chez les Annamites.

L’infanticide des lilies est une regie chez les Chinois Hakkas de la province de Canton ( Voy-
•1. Eitel : hak-ka. Notes and queries) :', 'ocr', 'review', false),
(220, '183', 'https://archive.org/download/lerituelfunerair00dumo/page/n220.jpg', 'lUiTHL fum:i:aikw DE« ANXAMITHS

18:;

deux qui, sans necessile, boivent du vin et depensent plus d''argent que n’exi-
ge leur entrelien journalier; les instituteurs qui manquent de severite; les
maitres qui traitent leurs domestiques sans bienveillance et, sans neeessite. les
exposenta des maladies; qui nuisent aux gens du village; qui simuleni I’ivresse
pour insulter leurs superieurs; qui, par leurs hypocrisies, suscitent des querelles
et des proces.

Tons ces pecheurs seront punis d’abord dans le grand enfer. Apres cetle
epreuve, ils seront precipites successivement dans chacun despetits enfers^ puis,
ils seront deferes an tribunal de la huitieme region.

Lesp/iaw quan (l)de cette Cour, d’un conimun accord avec les delegm^ des
six cours precedentes et dans le but de combattre la sorcellerie, redigerent un
jour le memoire suivant qui fut respectueusement transmis a Indra ;

c( Nous presentons, a I’Empereur celeste, cette proposition respectueuse qui
a pour objel de distinguer, parmi les crimes qui sont soumis au jugement de la
septieme Cour, les forfaits irremissibles^ aim que la peine de leur chatiment soil
aggravee, et que I’avis en soil donne aux mortels pour leur gouverne.

(( 1“Les menslrues, le cordon ombilical, le placenta sont des choses im-
mondes, et cependant il C''t des gens qui en font des philtres et qui pretendent
conferer, a ceux qui en usent, la sante el la longevite. Comment ces immon-
dices, sorties de la femme, pourraient-elles produire de tels effets ! S’il en etait
ainsi faudrait-il done croire que la bouche el les parties impures ne sont pas
differentes ?

Ceux qui usent de tels precedes, leur esprit ne pent qu’en elre oblitere,
leur bouchc et leur langue poUuees; bien plus, les prieres qu’ils recitentdans
ces circonstances, non-seulement sont sans effet pour le but qu’ils se proponent
mais encore constituent une faute grave.

« 11 en est qui prennent des os humains pulverises, on bien le cori)s

enlier, chair et peau, de leur propre enfant pour en faire des medecines ; qui
derobent des cadavres, des cranes et des ossements pour en confeclionner des
melefices, on bien qui les reduisent en poudre pour les incoi porer a I’ernail
des poteries.

« Ceux-la, quelque bien qu’ils aient fait d’aiitre part, el quels qu’aienl ele
leurs merites, ne pourront a leur rnort que difficilement racheler de pareils
crimes.

« Apres avoir epuise la serie des supplices infernaux, s’ils obtiennent de
transrnigret dans la voie hurnaine^ ils renaitront miserables el subironlla
perte d’un membre t>u d’un organe : oreille, nez, main, [)ied, mil ou levre, et
resteront infiimcs pendant toule leur vie.

''''ll le PItf''ni quan , c’esl r.AtrojJOS cliinois;il tieiit un livre, sorle de I''egisli''e uu sunt

iiiscriti!s toules les iietions des lionirnes. II y en a un certain nomlu''e dans cliaenne des
regions int''ernales, aupres des Cours de Justice.', 'ocr', 'review', false),
(221, '184', 'https://archive.org/download/lerituelfunerair00dumo/page/n221.jpg', '184

REVUE INDO-CHINOISE

c( 3" Quant a ceux qui ont pris la chair d’alFames agonisanls, pour eri faire
des gateaux qu’ils ont vendus sur le marche, leur depravation est extreme et
ils doivent etre punis proportionnellement. Leur peine sera done doublee, et
quand ils auront epuise la serie des supplices ils seront renvoyes en transmi-
gration dans la voie inferieure, sous la lorme d’animaux, afin qu’ils soient
manges a leur tour.

(( Les damnes de ces trois categories, s’ils n’ont pas, d’autre part, d’immenses
merites, ne peuvent echapper a ce chatiment ulterieur. »

Le Grand Juge de cetle Gour recompense les enfants qui ont pris la chair de
leur bras pour la faire manger a leur parents epuises et rnoribonds, afin de
leur rendre la sante (1) (fig. 1)8), ainsi que ceux qui ont jeune le vingl-
seplierne jour du Iroisieme mois en s’efforgant de ne commellre aucune faute.
II les renvoie en transmigralion sur la lerre, dans une condition superieure.

HUJTIEME REGION INFERNALE

Cour de Justice presidee par le roi Binh Bang

Compreiid le grand enter dc Bai nhiet ndo oli de laGran-

de Tristesse et de la Grande Ghaleur, et seize petits qui sonl :

\° Xa hang

Ou Ton est ecrase sous les voilures.

5“ Muon oa

Oil I’on eslprecipite dans I’eau bouillante.

3“ Todi qua

Ou Ton a les chairs rapees jusqu’aux os.

4" Lao lihong mi-

Ou I’on est torture par etoufiement.

5" Tien thiep

Ou Ton est depece avec des petits couteaux.

6® Thiuo-ng thank ^ |ll| .

Ou I’on doit manger des excrements.

7° Boan chi

Ou Ton a les pieds et les mains coupees.

8“ Tien tang

Ou Ton a les intestins perfores.

(1) Ceci est coiisidere coniine facie su|irenie du devoueinent et de la |)iete liliale. I.es
legendes chinoises sont reinplies de ces fails, qu’oii attribue a presque tons les lieros, enlre
autres a Quan-Ani la Misea-icordieuse, et a Quaii-Ue le dieu de la Guerre. — fa chair du bras
de I’uiifanl redoniie de la vitalite a I''organisiiie epuise des vieux parents.', 'ocr', 'review', false),
(222, '185', 'https://archive.org/download/lerituelfunerair00dumo/page/n222.jpg', 'RITUEL P^UNERAIRE DES ANNAMITES

185

9“ Trick tuy

Oil I’on a les moelles brulees.

\i)° Bao tra/iig ^J^-

Oil Ton a les intestins arraches.

i 1" Phan tieu

On Ton a le venire brule.

12“ Khai dw&ng pil

Oil Ton a la poitrine ouverte.

13" Qudc hung

Oil I’on a le ventre onverl.

14° Pha dinh nhue xl

On I’on ales os dii crane broyes et les dents brisees.

15° Con cat mi

Oil Ton a les chairs coiipees apres avoir ete battu.

16° Ciao-ng xoa

Oil I’on a les chairs arrachees avec un riiteau.

Cenx qiii n’ont pas assure a leiirs parents la noiirriturc et la sepullure ; ipii
leiir ont donne, ainsi qu’ii leurs beaux parents^ des sujels de plainie on de tris-
tesse, d’angoisse on de fatigue; si, an lieu de se corriger, ils ont persevere dans
leur faule, ils seront denonces par le Genie Tao (1). L’Einpereur du Ciel placera
aupres d’eux un demon qui les tourmenlera pendant leur vie ; apres leur
mort, ils subiront d’abord la serie des tourmenis de chacun des enfers, grands
et petits, depuis ceux de la premiere region jusqu’a cenx de la septieme inclu-
sivement ; puis, un demon les saisira par les pieds et les precipitera dans I’enfer
delaGrande Tristesse etde la Grande Chaleur. Ils epuiseront ensuite les tortures
des seize petits enfers consecutifs, el leurs cris de douleur s’entendront an loin.
Ils seront enfm renvoyes en transmigration inferieure, sous la forme d’animaux.

Uu peu a gauche et en arriere de la Imitieme region se tronve le lac de Sang
corrompu"(2); un pont perce de Irappes invisibles est jete par dessus (fig. 101),
les ames y sonl poiissees par des demons, et cedes qui sont designees par leurs
crimes pour y subir la peine disparaissent par les trappes et tombent dans le
sang; ce sont les arnes des vagabonds, des perturbateurs, des insolents, des
joiieurs, des debauches et des ivrognes.

On en fait parfois, dans les livres cliinois, un enfer special pour les femmes,
mais les Annamites y admeltent indislinclement, ainsi qu’on vient de le voir et
comme le montre la fig. 101, desdamnes des deux sexes. Une instruction spe-
ciale est du reste publiee a ce sujet et donne des details qui nc sont pas sans
inleret.

(1) Tiio than liiiP, encoi-e un des iioiiis du Genie de la cuisine,
Ire de la prosperite de la t''amille.

(2) Huyet 6 tri,

considere conime arbi-', 'ocr', 'review', false),
(223, '186', 'https://archive.org/download/lerituelfunerair00dumo/page/n223.jpg', 'RKVUE IN1)0-CHL\01S1'';

1 S( i

I(H(. — Ciiur lie Jiislii-e de llinh-Dniiij.

I,i'' Jugc rKorii|ieiiso lo Ipiujiliiitciii-s ilos iiiniiiisli.''i es.', 'ocr', 'review', false),
(224, '187', 'https://archive.org/download/lerituelfunerair00dumo/page/n224.jpg', 'RITUEL FUNERAIRE DES AJNNAMITES

Vvj, KH . — Huitieiue region inieninle.

Su[»|»licc lie r<riyseiiieiit. — Euler du lac de sang’ roi’i’oiniMi', 'ocr', 'review', false),
(225, '188', 'https://archive.org/download/lerituelfunerair00dumo/page/n225.jpg', '1S8

REVUE INDO-GHINOISE

« 11 nc I''autpas croire, ainsi que rafliriiienl certains bonzes, que I’enl''er rlii
Sang corrompu soil cxcinsivcment reserve aux femmes, (i qne les femmes
morles en conches y sont envoyees en expiation.

(( Les conditions de la naissance sont reglees par avance el racconchemcntesl
line fonction nalnrelle. Gelles qui en meurent ne sont pas coupables et ne san-
raienti''lre punies. — Mais il n’en est pas de meme si la victime, pendant sa
grossesse, a Iransgresse les commandements religieux ; si elle s’est approchee
d’nn puits^ on de la cuisine, on bien si, avant qne Ic vinglieme jour se soil
econle, elle a lave ses vetements sales et les a suspcndiis en Fair pour les fairc
secher. La faute, il est vrai, en incombe a son mari pour les trois dixiemes, mais
elle garde sept dixiemes de culpabilite qu’elle doit expier dans le lac de Sang
corrompu.

« Sont egalement envoyes en expiation speciale dans le lac de Sang corrom})n,
les epoux qui ont eu des rapprochements aupres des saintcs statues ou dcs tem-
ples; on bien dans tout autre endroit les 5^ et jours du 5e mois, le 3« jour
du 8e mois, le lO*^'' jour du 10*^ mois. Ceux qui aiment a voir cooler le .sang el
qui, en tuant des volailles, font jaillir le sang jusque sur I’autel du Genie de la
cuisine, ou sur des livres, des objets religieux, des ustensiles du cultc. La
[icine, pour chacnu d’eux, sera independaute de tout cequ’ils devroiil eiidurer,
dans lesautres enfers, pour Texpiation de leurs autres fautes.

« Geux qui, chaque jour, devant la jiortc de la cuisine, ont fait acte de contri-
tion, seront distingucs par le Genie de la cuisine qui leur imprimera sur le front
un des trois caracteres suivanls : tuan ^ tbuan ilp cai Les demons, sur
ce simjile sigue, les conduiront d’abord au tribunal dela premiere region oii ils
seront classes jiar categorie de signc semblable. Geux de la premiere calegorie
seront traduits direclement devant le tribunal de la septieme region, evitant anssi
les enfers |»i-ecedents. Geux de la deuxieme passeront a la huitieme el les autres
a la neuvieme region.

« Le Grand .luge de la huitieme Gonr recompense ceux qui, pendant leur vie,
ontele res|)eclueux envers les bonzes et ont donne de I’argent aux monasteres,
(lig. 100,) il les renvoie en ti’ansmigration ''sur la terre, dans une condition
superieiire.

NEUVlEMIi lUiGION INFERNALE
Cour de Justice presidee par le roi Bo Thi §5

Gom[)rend le grand enter A ti (1) petils qui soul :

do Khoo cot chwox than ■

On Ton dechire la chair el ou brule le corps.

(1) A-ti,ou At-ti transcriplioii chinoise du Sanscrit AViTClii, Ic dernier des liuit

enters cliauds. — Ce nom signitie ; enfer ininteirompn, parceque ses supplices consistent a
naitre et a niourir sans cesse, mais non sans espoir de redemption linale, Eilel, op, r.it.', 'ocr', 'review', false),
(226, '189', 'https://archive.org/download/lerituelfunerair00dumo/page/n226.jpg', 'RITUEL PUNRRAIRE DKS ANNAMITES

189

2o Triffu can loi cot

Ou Ton a les nerfs arrachfe et les os fendus.

3o Nha tkwc tdm can

Ou Ton a le cceur et le loie devores par les corbeaux.

4o Cdu thicc trdng phe

Ou Ton a les poumons el les intesdns devores par les chiens.

50 Than tien nhiet du

Ou Foil a le corps inonde d’huile bouillante.

Go Ndo Idem bat thiet bat xi

Ou Foil a le crane fendu, la langue et les denis arracliees.

7u Thil ndo vi dien

Ou Fon a le cerveau mange par les vers.

80 Tricng ddu lodt ndo

Ou Fon a la lete et la cervelle ecrasees.

00 Dwo-ng sue thdnh e

Oil Fon est encorne par des bones et rouge de gangrene.
10° Moc gidp dinh sai
Ou Fon a le crane ferase entre deux planches,
llo Ma tdm

Ou Fon vous use le coeur par le frottement.

I''io Phi thang tdm than
Ou Fon est plonge dans Fean bouillante.
l3o Hoang phong
Ou Fon est torture par les abeilles.
i4o Nghi thiem ngao dam
Oil Fon est devore par les Iburmis.

15o let cdu

Ou Fon est devore par les scolopendres.

IGo Tw sich doc sd todu khbuig

On Fon est mordu par les serpents venimeux.

Ceux qui ont transgresse gravement les lois hiimaines an point d’avoir ete
condamnes a la peine de Lanh-tri {la mort lente), ou qui ont ete decapites ou
etrangles^ subiront la peine de chacun des enfers precedents, grands et petits.
Arrives a la neuvieme region, les incendiaires, les empoisonneurs, ceux qui
ont compose des narcotiques (1), des abortils, des aplirodisiaqiies, des anaphro-
disiaques ; ceux qui ont aspire le souftle du nombril (2) ; qui ecrivent des livres

(1) Muon hu-ong en annaniite; thuoc mL Ces narcotiques sent composes de poi-

sons vegetaux, corame le cd doc du-g-c (datura).

(2) C’estun precede magique particulier aux Cliinois et qui n’existe [las, a notre connaissan-
ce, au Tonkin. II consiste a soutirer du corps tous les [)rincipes vitaux, an nioyeli d’aspira-
tions I''aites d’une certaine inaniere au-dessus du nomljril, qui est la porte de la vie.', 'ocr', 'review', false),
(227, '190', 'https://archive.org/download/lerituelfunerair00dumo/page/n227.jpg', '1

R K V I J F2 I N D 0 - C H I N 0 1 S K', 'ocr', 'review', false),
(228, '191', 'https://archive.org/download/lerituelfunerair00dumo/page/n228.jpg', 'llITflKL FflXKRAIRK Rl''IS ANNAMITRS

Fig''. lOit. — Neiivievie region iiifernale.

Montag''ne (it''s epees. — Snppliees des oiseaiix et des cliiens lievorants, de la iiieide ii liroyer.', 'ocr', 'review', false),
(229, '192', 'https://archive.org/download/lerituelfunerair00dumo/page/n229.jpg', '192

REVUE INDO-CHINOISE

licencieux ; qui riessinenl des obscenites ; qui fabriquent cles drogues pour pro-
duire la mulite, la surdite, la folie. Si, apres avoir ele exhortes, ils ne se repen-
leni j)as, ils seronl conduits d’abord dans les enfers de la deuxieme region, et
e])niseront la serie des supplices successifs et redoubles de la neuvienre region.

Les principaux instruments de torture de cet enfer sont : le cylindre de cuivre
incandescent que les damnes doivent tenir embrasse ; la meule sous laquelle
ils sont broyes, et la montagne des epees dont la vegetation est composee de
lames tranchantes et acerees (fig. 108).

Le Grand Juge de cette Lour renvoie en transmigration, dans la condition
superieure, ceux qui out depense leur argent pour aider les voyageurs en etablis-
sanl des bacs, en construisant des jonques, des voitures et des auberges sur
le bord des routes (fig. 10^), et ceux qui ont jeune le 8^ jour du 4® mois, le
et 15® jour de chaque mois, en jiriantpour la destruction des livres licencieux.

DIXIEME REGION INFERNALE

Derniere etape de I’dme avant la transmigration

Le Soiiverain de cette region s’appelle Chuyen ludn vw(rng , c’est-

a-dire le roi qui toiirne la roue (1). C’est une region tenebreuse qui se trouve au
dehors et a I’Est du Oc tieu thgch et directement en face des frontieres des cinq
corruptions (2). Elle est bordee par le fleuve de la Detresse (3) sur lequel sonl
jetes six ponts qui communiquent avec la rive, et dont cinq sont respectivement
en or, argent, jade, pierres et bois. Le sixieme est perce de trappes.

( 1 ) La roue dont il s’agit ici est la roue de la loi, on plidp tudn ; en Sanscrit,

niiARMATCHAKBA ; c’est I’pmbleme bouddliique du cycle des transmigrations, ou du passage
successif de tame dans le cercle des divers modes d''existence. La roue (Tchakra) est un sym-
bole de divine autorite, f(ui lombe du ciel lors de I’investilure d’un nouveau roi; il en est de
plusieurs sortes de metaux : or, cuivre ou ter selon le rang.

Le Saint Roi qui tonrne la I’owe se dit, en Sanscrit: Tchakravartti rad.ia, c’etait le
nom d’un soldat conquerant de la mythologie bouddliique, qui s’empara de tout ou partie
d’un univers. Le Tchakravartti annamite en est une reminiscence; mais ici, il tourne la roue
des transmigrations d’ou sortent les six couranls qui entrainent les etres dans la voie des me-
tamorphoses.

(2) Ngi lid yp]'' rappelle le Styx des Grecs.

(3) Les textes chinois des livres annamites disent Ike gian uga choc clu

corruptions, ou plutot les cinq centres de corruption sont : Mep ^Ijy
le kalpa (voir p. note); kien les vues doctrinales ; phien nuo les miseres de

la transmigration ; clmng sink , la vie universelle ; et tninh la destinee.

Troc corruption, est le kachaya du bouddhisme indou — {voy. Eitel : Sanscrit-
Gliinese-dict. — op. cif.).', 'ocr', 'review', false),
(230, '193', 'https://archive.org/download/lerituelfunerair00dumo/page/n230.jpg', 'BITUEL PUNERAIRE DES ANNAMITES

193

Les ames qui proviennent des neuf regions infernales que nous avons decrites
et qui ont epuise la serie des peines qui leur ont ete imposees, arrivent au fleuve
et le franchissent par I’un de ces ponts, selon que I’expiation les a plus ou
moins purifiees, et qu’elles doivent atteindre Tun ou I’aulre les quatre con-
tinents sous la forme humaine ou non, dans la condition superieure ou infe-
rieure, en qualite d’homme ou de femme. On a determine, pour celles qui
doivent transmigrer dans la voie des animaux, de quelle maniere elles devraient
rentrer dans la vie. 11 y a, disent les bouddhistes, quatre manieres de nailre :
d’une malrice, d’lm oeuf, de I’humidite et par metamorphose.

II y a quatre grandes classes d’animaux : ceux qui n’ont pas de pieds, ceux
qui ont deux pieds, ceux qui en ont quatre et ceux qui en ont cent.

Les damnes, transmigres dans les voies inferieures, deviennent apres leur
mort des Tick.

La region de la transmigration s’appelle Chuyen kiep so- (!) elle

est completement entouree de grilles de fer (le texte dit un filet) et a une etendue
de 700 gio tudn ; elle est divisee en 81 secteurs dont chacun possede un pavil-
Ion a terrasse {dink ddi dehors du fdetpartent des senders sinueux

et replies sur eux-memes comme des intestins de chevre (2). Ils sont au nombre
de cent huitmilleetdecriventdesmeandrescompliquessur les quatre continents
(3) qui sont: au Sud, le Diem phu de (4) ; a I’Est, le Phdt 6 ddi (5) ; a I’Ouest,
le Cogid ni (6) ; et au Nord le Udt ddi viel (7).

(1) Ce qui peut se traduire par : I’endroit ou par la rotation ^ (c’est-a-dire les re-
naissances), on revient dans le kalpa c’est-a-dire a la vie du monde terrestre.

{^) Duong trang te Id,

(3) Tu- bo chdu Ces continents ou iles sont groupes et orientes autour du

mont Merou (Sumeru) ^ou qui supporte le Ciel.

(4) Le Diem phii de est le Djamboudwipa (djambudvIpa) ; il a la forme d’un trian-

gle, d’oii son nom Sanscrit djambu noin d’un arbre dont les feuilles sont triangulaires
{peut-etre, dit Eitel, I''Eugenia jambolana). L’Est du Diem phii de est gouverne par

Nhdn vwng Ai le roi des hommes (narapati): le Sud par Two-ng vic-o-ng ,

le roi des Elephants (gadjapati) : I’Ouest par Boo vico-ng ^ J le roi du Tresor ou du

Parasol prteMX (tchatrapati) : le Nord par Met viromg le roi des Chevaux

(AS’VAPATI).

(5) Le Phdt 6 ddi est le PURVAVlDEHA; il est de forme circulaire et ses habi-

anls ont la figure en demi-lune. On 1‘appelle encore file (ou continent) des vainqueurs de

tl’Esprit,

(6) Le Co gid ni est I’aparagodana. Son etymologie sanscrite est donnee ainsi

par Eitel : « le continent de YOuest (apara), oil les habitants se servent de bestiaux (go) en
guise de monnaie (dana) ». 11 est de forme circulaire et ses habitant ont la figure ronde.

ua -I. n

(7) Le Udt dan viet

est I’uTTARAKURU OU KURUDViPA ; il est le plus eleve
L) des quatre continents, Sa forme est carree et ses habitants ont la figure carree.

Ritucl funeraire 13', 'ocr', 'review', false),
(231, '194', 'https://archive.org/download/lerituelfunerair00dumo/page/n231.jpg', '194

REVUE INDO-CHINOISE

Fip;. 104. — Cour de Justice de Chuy^n-Ludn .

Le Grand Ju^e recompense ceux rjui ont noiirri les atlamds. — Pavilion de Menti Ba.', 'ocr', 'review', false),
(232, '195', 'https://archive.org/download/lerituelfunerair00dumo/page/n232.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

195

Fig. 105. — Dixieme region infernale.

Siipplice des meurtners et des lemnies de niauvaise vie. — Le fleuve de Ja Detresse.', 'ocr', 'review', false),
(233, '196', 'https://archive.org/download/lerituelfunerair00dumo/page/n233.jpg', '196

RITUEL FDNERAIRE DES ANNAMITES

L’inlerieiir du Chuyen Idem so- est noir comme le charbon et la laque, il
renferme les chemins des Tich.

L’exterieur est liimineux, transparent comme le cristal ; on y distingue a la
plus grande distance un duvet, un lil de soie ; les Esprits qui surveillent et exami-
nent les ames qui arrivent dans ce lieu voient d’un coup d’oeil, a leur forme, a
leur qualite, la voie dans laquelle elles doivent transmigrer. Ges Esprits sont des
justes qui se sont distingues, sur la terre, dans ta pratique de I’humanite et de
la piete fdiale. La mission qui leur est contief aux enfers dure cinq ans; apres
quoi, s’ils ontete irreprochables, ils progressent d’un degre dans la hierarchic ;
mais s’ils ont eu des defaillances, ils sont retrogrades.

Les pecheurs endurcis, les grands criminels que les epreuves infernales n’ont
pas suflisamment purifies regoivent, en arrivant dans la dixieme region infernale,
un chatiment supreme : ils sont frappes jusqu’a la mort et deviennent des Tich ;
ceux qui, un pen moins coupables, sont renvoyes sur la terre en qualite d’ani-
maux, devronl fournir trois existences terrestres successives sous la meme forme ;
ils pourront ensuite reprendre la plus basse condition de la forme humaine si,
pendant ces trois existences animales, ils n’ont tue aucun eire vivant.

Les lettres qui ont etudie le livre sacre des Changements (1), les religieux
qui ont eudie les livres saints ne subiront, en recompense de ces merites, au-
cune peine dans les enfers; ils seront amenes directement a la dixieme region
ou Ton feraleur portrait (!2), et on Ton enregistrera leurs noms dans le livre de
la Naissance, de la Chute et de la Decadence (3). Puis, on les conduira aupres
du genie Menhbci (4), qui est la divinite de laterrasse de I’Oubli (5)

(fig. 104), ou ils boiront le Me tliang qui leur fera perdre le souvenir du

passe, et ils seront ensuite renvoyes en transmigration dans la voie humaine.
Dependant, pour I’expiation de leurs fautes passees, ils seront condamnes selon
la gravite de ces fautes a mourir jeunes. Ceux d’entre eux dont les merites
auront egale les fautes, et ceux dont les merites auront depasse les fautes
transmigreront dans la voie humaine ; mais les uns deviendront des femmes et
les autres des hommes ; ceux-la seront laids et orgueilleux, ceux-ci beaux et
modestes.

Ceux dont les fautes auront depasse les merites transmigreront dans la voie
animale.

(1) D}Ch king.

(2) Hoi ky bon lai dion muc ^ •

(3) Boa lac sink sack

(4'') Menh bd etait uiie sainte femme du temps des Han, de la dynastie anterieure ; elle de-
meura vierge et atteignit I’age le plusavance, ne cessant d’exhorter les hommes a respecter la
vie des animaux. Elle avail conserve toute lafraicheur de la jeunesse ; ses cheveux seuls etaient
devenus blancs, mais ils etaient fins comme les plumes de f’Aigrette. Elle fut placee dans les
enfers, en qualite de Genie de la Terrasse de I’Oubli.

(5) Khu vong dai', 'ocr', 'review', false),
(234, '197', 'https://archive.org/download/lerituelfunerair00dumo/page/n234.jpg', 'RITUEL FUNBRAIRE DES ANNAMITES

197

S’il y a, dans les premieres categories de ces damnes, des femmes on des
filles qui craignent de n’avoir pas la force morale suffisante pour resister aux
tentalions humaines, elles pourront echapper a la transmigration et obtenir de
demeurer dans I’enfer en qualite de demons.

II en est qui demandent, pour d’autres molifs, a jouir de la meme faveur ;
ce sont les fllles honnetes seduites par des celibataires ou par des liommes
maries, et qui sont mortes de desespoir ; les filles qui ont ete introduites
dans de mauvais lieux, ou aupres de particuliers en qualite de maitresses, soit
par force ou par ruse, soit encore de leur plein gre mais avec la promesse,
non tenue, de voir leurs parents secourus et assistes; et encore les veuves
qui, seduites, sous la promesse de I’entretien de leurs enfants, ont ete abandon-
nees et reduites a la misere, au desespoir, a la mort.

Voyant leurs siiborneurs reussir dans la vie, elles demandent a f Empereur
celeste de leur permettre de rester parmi les demons, afm de pouvoir assouvir
leur vengeance ; maisleSouverain Juge leur repond : « Vos suborneurs ne sont pas
encore parvenus au terme de leur existence et, d’autre part, ils n’ont pas epuise
la somme de bonheur qui leur est due pour leurs merites anterieurs ; vous ne
pouvez done exercer contre eux aucune vengeance qui derangerait I’execulions
des sentences primitivement rendues. Toutefois, je vous autorise a revenir sur
la terre comme fantomes, et vous pourrez, a votre gre, leur inspirer de mauvaise
tentations et leur tendre des pieges. Quand fheure de la mort aura sonne pour
eux, ils seront juges pour le tort qu’ils vous ont fait et punis dans les enfers » .

A droite de la dixieme region infernale se trouve la Ville des viclimes (1). Ce
n’est pas un enfer, on n''y endure aucun tourment ; e’est un lieu ou se rendent,
a leur mort, ceux qui ont succombe victimes de criminels ; ils y attendent fheure
de la mort de leurs meurtriers qui doivent etre punis en leur presence.

Ces meurtriers y endurent tous les supplices imaginables, et leur peine dure
jusqu’au jour qui a ete fixe par le Ciel pour la transmigration de leurs victimes ;
ensuite, ils sont conduits au tribunal de la premiere region pour y etre exa-
mines et condamnes sur leurs autres mefaits, puis ils recommencent a expier
dans la serie des enfers.

Ceux qui ont peri de mort violente et meritoire, pour leurs parents, pour la
verite, pour la patrie, deviendront de suite des genies.

La terrasse de I’Oubli s’eleve devant le palais du roi de la dixieme region infer-
nale ; e’est une construction d’une tres grande hauteur, divisee en cent-huit
sections ; on y accede, par le cote Est, au moyen d’un chemin large d’un pied
quatre pouces. Dans chacune des sections sont preparees des coupes, pleines
d’un breuvage qui a la propriete de faire perdre le souvenir de tous les faits de
I’exi.stence precedente. II en est qui refusent obstinement de boire, on les y con"
traint en leur entravant les pieds et les mains, et en leur introduisant dans le

(1 ) U6ng tir thanh', 'ocr', 'review', false),
(235, '198', 'https://archive.org/download/lerituelfunerair00dumo/page/n235.jpg', '198

REVUE INDO-CHINOISE

Fifr. 1116. — Cour de VEmperewr Phong d6', 'ocr', 'review', false),
(236, '199', 'https://archive.org/download/lerituelfunerair00dumo/page/n236.jpg', 'RITUEL PUNBRAIRE DES ANNAMITES

Fig. 10". — Un des pavilions d’attente des cnfcrs le Donij nhac pliu (Departcment
du pic sacre de I’Esl)

199', 'ocr', 'review', false),
(237, '200', 'https://archive.org/download/lerituelfunerair00dumo/page/n237.jpg', '200

RITUEL FUNERAIRE DES ANNAMITES

gosier un tube de bambou. Tons ceux qui out bu sent accompagnes par des
demons jusqu’au pont flottant du Sezame roux et des Bambous amers (1), qui est
jete sur un lleuve aux eaux ronsses (fig. 105). Du centre de ce pont, on apergoil
une haute moiitagne rouge sur laquelle on lit une exhortation a la vertu.

Des que les ames arrivent au pont, elles voient surgir des eaux rousses deux
grands demons ; I’un est coiffe d’un bonnet de sole noire, vetu d’un habit de
satin broebe ; il tient a la main un pinceau, du papier, et porte sur I’epaule une
lance aceree ; a son cote est attache un instrument de torture (fig. 108). II a les
yeux ronds et ecarquilles, il pousse sans cesse des eclats de rite, son nom est
Hoat v6 thw&ng (2).

L’autrea le visage bistre, sillonne de rides sanglantes ; il est vetu de blanc,
porte a la main un cadre a calculer, sur I’epaule « un sac de riz, autourdu con
un chapelet de taels d''or et d'' argent en papier (fig. 109) ; il a Pair maussade
et gemit sans cesse. On I’appelle TiV hiru phiin, e’est-a-dire : gtii

separe les morts des vivants (3).

Ils sont, disent les Annamites, charges Tun et I’antrc de plonger les ames
dans le fleuve de la tristesse.

Quant les ames sont immergees dans le lleuve, elles deviennent comme
etourdies d’ivresse, elles paraissent affolees ; elles ont ensuite conscience de
leur destin. Les unes sont heureuses de renaitre dans la voie bumaine ; les
autres sont desolees de leur future condition, pleurent d’angoisse et se
lamentent de n’avoir pas, au cours de leur vie precedente, acquis plus de
meriles. Ilelas, les remords sont vains et les regrets tardifs, le lleuve les
emporte et, dans ses tourbillons, les dirige respeclivement sur chacun des
six courants par lesquels elles doivent se reincarner au monde.

(( Tout devient obscur, dit en terminant I’auleur du livre ; deux pieds brisent
le char de vie expulse, par le fleuve rouge, du sein maternel ; un cri, il tombe
sur le sol et voila de nouveau un homme. La vie terrestre se rallume, les dcsirs
naissent, les souffrances commencent ! C’est toujours le meme elre et pourtant
il semble different ; c’est que Tame a perdu, par le breuvage de I’oubli et
I’immersion dans le fleuve de la tristesse, le souvenir de ses origines, de ses
existences anterieures, le sentiment du devoir et de la responsabilite des actes.®

Les Grands .luges infernaux relevenl d’un Souverain Juge que I’on appelle

(1) Ma tu- kho true cau, ^ ^

(2) Ho.at v6 tliu-i''rng, ® M , signifie Impermnnence tie la vie. C’est un axiome clout
les Annamites ont fait un personnage (V. page 16, note 2).

(3) Ce personnage est assez enigmatique et nous pensons que la description dutexte anna-

raite, que nous avons donnee ci-dessus d’apres le Ngoc lich, esterronee. Le soi-disant

chapelet de taels nous semble citre une enfdade de vertebres ; le sac de riz paraitrait bien
inutile si ce n’etait pour y enfermer les ames. Peut-etre est-ce la tout simplement la Mart, ou
le demon charge de mettre un terme a la vie terrestre des etres.', 'ocr', 'review', false),
(238, '201', 'https://archive.org/download/lerituelfunerair00dumo/page/n238.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

201

I’Empereur Phong do (*); ce nom^ Phong do, est celui d’une localite situee
dans I’Ouest du Sse-Tchouen, ou les puits de naphte sont nombreux; ces puits
ont du etre regardes jadis par les Ghinois comme les portes de I’enfer.

Phong do siege au milieu d’une veritable Gour ( fig. 106 ) ; il rend des decrets
et en assure I’execution par I’intermediaire des Grands Juges que nous venons
de passer en revue ; il est le Pluton des enfers annamites. Les instructions de
Phong do sont la paraphrase d’edits sur le bien et le mal, des amplifications
de textes sacres sur les sanctions penales. 11 ramene toutes les punitions a la
loi naturelle et ineluctable de la consequence des oeuvres, la loi du karma,
dont il surveille 1’ application.

APERgU DES INSTRUCTIONS DE PHONG DO

« Geux qui voient souffrir des creatures sans les secourir; ceux qui ne sont
pas reconnaisaiits des bienfaits repus; ceux qui sont en haine perpetuelle
d’autrui; bien qu’ils s’efforcent, pac des macerations, de se rendre dignes de
la voie des saints (f|i| eviteront seulement d’expier dans les enfers. Apres
leur mort ils deviendront, selon la balance de leurs actions, des fantomes des
montagnes (stni yen |Jj ou des fantomes des arbres (jnoc khdcli
ou des cwo’ng thi ^ ou des ames errantes ( du hon ^ 11s pourront

encore etre appeles a animcr, pendant une periode de 110 ans, des corps d’ani-
maux intelligents.

S’ils rachetent leurs fautes ils transmigreront dans la voie superieure, mais
s’ils demeritent encore ils seront tues par la foudre et deviendront des Tich.

Geux qui meurent dans les combats; s’ils ont combattu pour les mechants>
pour ceux qui ont attaque pour voler, violer et tuer, iront en enfer; s’ils on
combattu pour les bons, pour ceux qui defendent leur pays, leur famille, leurs
biens^ qui evitent le pillage, le viol et I’incendie ; encore qu’ils auraient ete
mutiles, que leur cadavre aurait ete decapite, coupe par morceaux, que les
fragments en seraient disperses et pourris, seront renvoyes sur la terre, absous
de leurs fautes anterieures, et transmigreront dans une condition elevee.

Les femmes ou les lilies qui, sur elles-memes, pratiquent I’avortement et
cedes qui, apres leur delivrance, jettent leur fruit dans la riviere, sont plus fero-
ces que les bMes. Les parents qui tuent leurs enfants sous le pretexte qu’ils
n’ont pas le moyen de les nourrir ne sont pas differents des assassins ordinaires ;
les enfants sont la substance meme de leurs parents, leurs propres os et leur
propre chair; comment la main peut-elle aussi facilement commettre un tel
forfait ! Si vous ne pouvez resister a vos passions charnelles, pourquoi essayer
d’en detruireles consequences et en jeter le fruit innocent en pMure aux poissons!

Ne savez-vous pas que c’est une lourde faute et que les ames de vos victimes
vous attendent pour I’expiation? »

(1) Phong do dai d^', 'ocr', 'review', false),
(239, '202', 'https://archive.org/download/lerituelfunerair00dumo/page/n239.jpg', 'f

*

202 REVUE INDO-CHINOISE

Fig''. 108. — Hoat vd thu’o’ng
Ct''liii i|ni li.''ce I''lieure de l;i mort.', 'ocr', 'review', false),
(240, '203', 'https://archive.org/download/lerituelfunerair00dumo/page/n240.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

Fig''. 109. — Tu'' hu’u phdn.
Celui qui va cliercher les niorls.', 'ocr', 'review', false),
(241, '204', 'https://archive.org/download/lerituelfunerair00dumo/page/n241.jpg', 'COMMENT ON JUGE LES AMES

DANS LES ENFERS ANNAMITES

Un livre de propagande religieuse, repandu a profusion dans lout le pays
annamite, nous donne decurieux details sur la fagon dont les actions humaines
sont appreciees par les juges infernaux. Ce livre, d’origino cbinoise, est intitule
Hoi dtpo-ng nhdn qua TE] ^ ® ce qu’on peut traduire par; la loi du Karma
dans la transmigration, oubien encore: deln transmigration, d''apr''es la loi de
la consequence des oeuvres. Les exemplaires de ce livre, quel’on trouve a Hanoi,
ont ete graves par Biep lu Idm et imprimes au monastere de Cat Link, du village
de Yen Trach, pres le temple de Confucius, a Hanoi.

II est redige sous forme de recit d’un temoin oculaire, et rappelle ainsi la
descente d’Eneeaumonde souterrain (1), fiction qui, en Europe, servit demodele
a tant de poetes posterieurs.

Les descriptions qiie nous avons donnees, dans les chapitres precedents,
de scenes infernales tour a tour barbares, repugnantes et ridicules, precedent
des livres bouddbiques mais elles ont recu, par I’interpretation, une empreinte
speciale el se sont augmentees, au contact cbinois et annamite, de tableaux
grotesques. 11 est remarquable, toutefois, de voir combien sont frequentes les
analogies enlre ces scenes et quelques-unes des peintures dogmatiques des difte-
rentes confessions catholiques : le lac de sang, le pont des ames, les fleuves de
glace, entre autre*, lesquels sont mentionnes dans les nombreux voyages aux
pays surnatur els qui emaillent la litterature sacree des premiers siecles de
I’Eglise (2); et combien la plupart des tourments de nos ebfers tonkinois se
retrouvent dans la peinlure crue et realiste de I’enfer de Dante-

Ce qui domine dans les jugements qui vont suivre, c’est le soiici d’un enseigne-
ment moral plutot que dngmalique ; I’auteur a fait une oeuvre d’edification. Son
but, en terrifiant les pecbeurs par d’borribles tableaux, estlememeque celui
que se proposait Dante : « arracher a leur misere ceux qui vivent de la vie pre-
sente et les conduire a la felicite » (3).

RESUME DU TEXTE DU Hoidwang nhdn qua.

Dans la sous-prefeclure de Hieu can (province de Ho quang), vivait un

(1) ViRGiLE, Eneide, vie livre.

(2) Quelques-unes proviennent des revelations attribuees A Lazare le ressuscite, mais les
Peres de I’Eglise ne leur accordent aucun credit. D’aiitres proviennent des recits de Saint Carpe,
Saint Sature, Sainte Perpetue, Sainte Christine, qui ont et6 ravis au Paradis et promenes aux
enters. D’autres encore sont dues a Alberic, cemoine du mont Cassin qui, au xiF siecle, visita
I’enfer sous la conduite d’un ange ; a Petro de Barsejape, a Fra Bonvesin da Riva (Scenes du
jugement dernier, xiiieet siecles) etc.

(3) Lettre de Dante a Can Grande pour lui dedier son livre du Paradis (Opere Latine, Mit-
de Guiliani, II, 34-36).', 'ocr', 'review', false),
(242, '205', 'https://archive.org/download/lerituelfunerair00dumo/page/n242.jpg', 'RITUEL PUNERAIRE DES ANNAMITES

205

eludiant, tres fervent adepte de la religion bouddhique. II ne comprenait pas
tons les textes des livres sacres, mais il observait scrupuleusement la discipline,
jeunait souvent, et conservait son coeur en etat de purete ; ses concitoyens le
lenaient pour un sage, les religieux pour un saint homme.

Le 3e jour du 2e mois de I’annee Mau Ngo, il se leva de bon matin afin
d’olfrir un sacrifice au Bouddba ; mais tout a coup, comme il etait en prieres,
des diables survinrent qiii s’emparerenL de lui et I’entrainerent en enfer.

On le fit abord comparaitre devant le Genie du sol Tho-dia puis de-
vant Thdnh-Hodng lequel I’envoya, au bout de trois Jours, au pavilion de

rOuest et de la au pavilion de I’Est (^1). Le quatrieme jour il comparut devant le
tribunal de B6-Thdng 11 n’etait pas seul devant ce Tribunal; autour

de lui se pressait une foule de miserables porteurs de cangue, dont les vete-
ments dechires et souilles et la chevelure en desordre lui causaient une
repugnance extreme. Chacun de ces hommes portait une planchetie sur laquelle
etait indique le motif de sa comparution devant le juge infernal. Le lettre,
sur le front de qui brillait une sorte de lueur qui n''existait pas sur le front des
autres, portait egalement une planchetie etsur cette planchette on lisait : Lang
si ky, boucher de baffles.

Quand le juge le vit arriver devant lui, il remarqua I’aureole et parut fort
surpris de ce signe qui est I’apanage des saints et des sages; il interpella le
lettre et lui dit :

« Combien, pendant ta vie, as-tu tue de buflles ? »

(( Je n’en ai tue aucun », repondit le lettre.

« Comment, reprit le juge, tu n’est pas un boucher de buflles ainsi que I’indique
ta planchette ? N’es-tu pas originaire du village de Le thu ? »

« Non, repondit le lettre, mon village s’appelle Ly thu. »

« Quel est done ton age » ? demanda encore le juge.

« Jai quarante-et-un ans. »

« Quel jour et a quelle heure es-tu ne ? »

« A I’heure Thin, le ler jour du mois. »

Le juge consulta de gros registres dans lesquels sont inscrites les actions de
tons les hommes de la terre et il dit :

(1) Ces pavilions ou departements d’attente sont aunombre de cinq ; ils’correspondent chacun
a une des grandes montagnes sacrees de la Chine (fig. 107), et portent le nom de ces mon-
tagnes, il y a :

Bong nhgc phu, qui est al’Est et correspond au Thai so-n ^(Jj, dans le Chan-si.

Nam nhac phu, au Sud, correspond a Hanh son frlh , dans le Hou-nan.

Tag nhgc phu, a I’Ouest, correspond a Hoa so^n dans le Chen-si.

Bdc nhgc phu, au Nord, correspond a Hanh-so-n taih , dans le Tche-li.

Trong nhgc phu, au centre, correspond a Tung-sun dans le Ho-nan.', 'ocr', 'review', false),
(243, '206', 'https://archive.org/download/lerituelfunerair00dumo/page/n243.jpg', '206

REVUE INDO-CHINOISE', 'ocr', 'review', false),
(244, '207', 'https://archive.org/download/lerituelfunerair00dumo/page/n244.jpg', 'RITUEL FUNKRAIRE DES ANNAMITES

207

Fig. IH. — Les Ames des jJistes sont Iransporlies au del.', 'ocr', 'review', false),
(245, '208', 'https://archive.org/download/lerituelfunerair00dumo/page/n245.jpg', '208

RITUEL FUNERAIRE DES ANNAMITES

« II y a eu meprise, cet liomme ne devrail pas etre ici ; sa naissance ne
Concorde pas avec celle du boucher, el le livre indique qu’il ne doit mourir
qu’a lage de 78 ans. Celui dont il a pris la place est un nomme Lang si ky, du
village de Ly thu, il n’est age que de trenle-six ans et deja il a tue trois cents
buflles et cliiens pour en vendee la chair ; de plus, il s’est rendu coupable d’un
grand nombre do mebiils et doit subir sa peine dans trois enfers differents. »
Il poursuivit en s’adressantau lettre. « Quanta toi dont la tete est aureOlee, tu es,
je suppose, un hommepieux et vertueux? » Le lettre repondit : « Jusqu^ici, je n’ai
fait aucun bien, mais j’ai soigneusement evite de faire le mal. Depuis Page de
dix-sept ans jusqu a ce jour, e’est-a-dire depuis vingt-quatre ans, je n’ai pas
mange de viande, je n’ai jamais cesse d’adresser mes prieres aux Kim cmo’ng,
et j’ai offert Irois-cents fois le sacrifice au Bouddha. » ;

Le juge reprit: « Tu es, en effet, un homme pieux et vertueux; le demon qui
t’a amcne ici est coupable. Retire -toi sous le pavilion Occidental, je Ivais prier
le l oi des Enfers de te ramener sur la lerre ».

Deux Esprits vetus de bleu s’avancerent alors, et conduisirent le Ijettre dans
un pavilion sur la porte duquel on lisait : Pavillm Occidental {Taij San).

Quand il entra, un bonze et une bonzesse, un ch i|)e!et a la main, s’y trouvaient :
ilsseleverent pour le saltier et leprierent dese reposer. Apres quelques instants,
on vint le chercher pour le conduire devant le roi des Enfers.

Le palais du roi des Enfers etaitd’a^^pect redoutable; il n’avait pour ornements
que des inscriptions. Le lettre put lire au-dessus d’une porte :

Ici Voyijuge les antes dv pays de Kinh citau.

Et de chaque cote : Que les mediants fremissent.

Que les bans se rassurent.

En face, un grand tableau portait les mots suivants :

Pas de pitiepour lespervers.

Le miroir NghiSp (1) est liinpide et profond, il reflete les sentiments les plus
caches.

Plus loin, sur deux colonnes :

L’enfer est un as He tenebreux et inexorable.

Ow les superbes comme les humbles doivent expier.

A I’entree d’un escalier:

On ne pent atteindre le Ciel que par V escalier de la vertu.

Au-dessus d’une porte de fer :

La porte de I’enfer s''ouvre d''elle-meme devant le crime.

Au-dessus d’une autre porte :

Aucun pecheur ne pent se souslraire au chdtiment.

Et de chaque cote :

Celui qui, sur la terre, fit le mal sans remords,

0)

IShgiep, le reflet des actions.', 'ocr', 'review', false),
(246, '209', 'https://archive.org/download/lerituelfunerair00dumo/page/n246.jpg', 'RITUEL EUNKRAIRE DES ANNAMlTES

209

Dans ce lieu souffrira sans misericorde.

C''est en gravissant la montagne des epees; c''esten grimpanl a Varhre des
poignards, gue Von comprend la gravite des [antes qu''on a commises.

Aupres du palais, le Lettre remarqua un enfer special pour les bonzes el
pour les neophytes, il lut ;

Les lois humaines ne chdtient point les religieiix hypocrites, mais la loi
bouddhique ne leur pardonne jamais.

Les lois humaines ne chdtient point les religieux imposteurs, mais la loi
bouddhique est sans pitie poureux.

Le roi des Enfers dit an Lettre : « Tu as ele amend ici a la place d’nn
autre; Theure de ta mort n’etait pas encore venue; lu devras done relourner
sur la terre. Je vais envoyer des diables pour saisir le boucher du village
de Ly-thu, et faire comparaitre devantmoi les demons qui se sont Irompes a
ton prejudice ; ils recevront devanl toi qualre-vingts coups de baton et sei’ont
ensuite enfermes en prison, (juantaux Esprits, preposes a la redaction des ecri-
teaux, ils seront (''galement punis ».

Puis, le Roi, d’un ton bienveillant, interrogea le Lettre:

a Quelle est ta priere favorite? » lui demanda-t-il .

«.( La priere aux Kim Cico-ng ^ p]l| » repondit celui-ci.

« C’est une priere efficace », reprit le roi. « Et combien de livres religieux
as-tu lus jusqu’a ce jour?)>

« J’en aioublie lenombre; je sais seulement quej’ai prie pendant seplans, et
que j’ai pratique le jeune bouddhique pendant vingt-quatre ans ». — Un assistant
consulta un gros regislre et dit au Roi ; « Je vois, sur la feuille qui le concerne
dansle livre des actions des hommes, qu’il a lu trois mille cinq-cent-lrois livres ».

Le Roi reprit :

(( Tu vivras encore longtemps; lis jusqu’a la fm deles jours. Mais, com-
prends-tu la signification des prieres ? »

(( Je ne la comprends pas toujours, dit le Lettre; mais, je prie neanmoins
avec ferveur ».

(( Pratique la vertu, dit le Roi; fais du bien autour de toi ; exhorte les autres
a faire le bien, et tu en retireras de grandes graces dans la vie future. Si tu
pries sans comprendre, tu n’obtiendras que trois graces sur dix; il faut t’effor-
cer de comprendre^ et tu obtiendras alors les dix graces entieres ».

Le juge dit au Roi :

« Get homme est mort depuis cinq jours ; son ventre est refroidi, et peut-etre
sa famille a-t-elle deja enterre son corps; il est difficile de le faire re vivre
sans eveiller I’attention du monde. De plus, il serait a craindre que I’Empereur
de Jade {Nggc-di apprenant cette fatale meprise, ne nous punit tous

les deux ».

« Ne craignez rien, dil le Roi; vous savez que, chaque mois, les2e, 5^ et
jours, nous envoyons les pecheurs devant les Grands Juges, et que ciiaqus

Rptuel (uneraire U', 'ocr', 'review', false),
(247, '210', 'https://archive.org/download/lerituelfunerair00dumo/page/n247.jpg', '^10

tlEVUte iNDO-CHlNOISE

jugement nous revele, de plus enplus, I’etat d’indifference religieuse deshommes
de ce siecle; aujourd’hui, sur la terre, on ne croit plus aux chatiments de I’En-
fer. Je veux doncgai der ici ce Lettre; il assistera a nos jugements; je le rendrai
lernoin de I’execution de nos sentences. II retournera ensuile sur la terre, pour
rendre compte de ce qu’il aura vu et entendu. Donnez-lui une pilule de vie, pour
entretenir la chaleur de son coeur, et dans huit jours il retournera sur la terre.
Sans cette precaution, il ne pourrait plus revivre dans le corps qu’il vient de
quitter ».

Le Lettre avala une pilule de vie et, en attendant I’ouverture de I’audience
infernale, le colloque suivant s’engagea enlre lui et le Roi :

Le Lettre: « Quelles sont ces ames avec lesquelles je me suistrouve au Pavil-
ion de rOuest » ?

Le Roi : « Ce sont des ames qui arrivent de la terre; elles doivent d’abord
se rendre au Pavilion Occidental; ensuite^ on les amenedevant moi poureire
examinees, et enfm on les conduit au Pavilion Oriental. Alors, selon la sen-
tence rendue, les unes retournent sur la terre pour transmigrer sous une
forme aniinale, delerminee par le jugement, et les autres vont expier dans
les Enlers. Quant aux innocents, aux vertueux, nous les faisons conduire
au Palais du Ciel (Thien-Bw&mi par le Garcon d’Or et la Fille de .la-
de {Kim- Bong, Ngoc-Nie ^ »■

Le Lettre : « Qu’est-ce que le Ciel ? »

Le Roi : « Le Ciel est la Lumiere par excellence ; ceux dont la conscience est
pure comme la lumiere vont au Ciel ».

Le Leltri : « Qu’est-ce que I’Enfer » ?

LeRoi : .< Les profondeurs humides ettenebreuses sont I’Enfer; ceux dont la
conscience est tenebreuse vonten Enter ».

Le LetM : « Ceux qui vont au Ciel et ceux qui vont en Enter doivent-ils
encore transmigrer ? »

Le Roi : « Comment ceux qui soul au Ciel pourraient-ils transmigrer ? »

Le Lettre : « Quels sont ceux qui transmigrent ? »

LeRoi ; « Sur milleames qui paraissenl devant moi, une ou deux seulement
vont au Ciel et quelques autres descendent aux Enters ; le reste est renvoye en
transmigration. Ceux qui, pendant toute leur vie, n’ont tait que le bien et n’ont
jamais tait le mal vont au Ciel. Ceux qui n’ont fait que le mal et n’onl jamais
fait le bien, vont en Enter el y expient; ceux qui n’ont fait ni bien ni mal, etceux
qui ont fait a la fois du bienet du mal, sontrenvoyes en transmigration ».

Le Lettre : « Comment jugez-vous celui qui, ayant debulepar le bien, tombe
ensuite dans le mal ; el celui qui ayant d’abord fait le mal se corrige ? »

Le Roi : « Si le mal a succede au bien, nous retenons seulement le mal etnous
condamnons. Si le bien a succMe au mal, nous retenons seulement le bien et
nous absolvons ; mais dans I’un et I’autre cas, il taut que la somme des actions', 'ocr', 'review', false),
(248, '211', 'https://archive.org/download/lerituelfunerair00dumo/page/n248.jpg', 'niTUEL FUNERAIRE DfiS ANNAMITES

211

finales, en bien on en mal, I’emporte sur les autres; alors, selon qu’elle I’em-
porte de beaiicoup ou de pen, nous punissons on nous recompensons en pro-
porlion ».

Le Lettre : « Ainsi done, si un pecheur se corrige a la fin de sa vie, vous le
rangez an nombre des hommes verUieux, et vous ne lui tenez aucun compte de ses
fautes anterieures ; et si un homrne vertueux vient a faillir vers la tin de sa vie,
vous le considerez comnae un pecheur, el vous ne lui tenez aucun compte de ses
merites passes » ?

Le Roi : « Ge n’est pas ainsi : Le pecheur qui se convertit a la fin de ses jours
rejouit le coeur de I’Einpereur Celeste ; il ne compte pas pour cela an nombre
des Saints; mais ses fautes sont diminuees, pour une bonne action, dans une
certaine proportion. II en esl inversement de meme pour I’liomme vertueux qui
succombeau mal ; ses merites acquis sont, pour chaque faute, diminues d’une
fraction ».

Le Lettre : « J’ai vu souvent, sur la terre, les hommes de bien rester pauvres;
tandis que les mauvais s’enrichissaient et alteignaienl aux plus hauls honneurs.
Si les Voies Celestes sont ainsi injustes, I’homme ne pent comprendre »?

LeRot: « Le Ciel est juste; la Loi de la Consequence des Oeuvres est immuable,
et aucune action ne se perd. La Consequence des (Euvres ne se manifeste pas
dans la vie presente, mais bien dans la vie future ; elle determine les conditions
dela transmigration. Ceux qui jouissent de la fortune et des honneurs, ont me-
rite ces biens par leurs vertus dans une existence precedenle ; mais si, dans leur
vie actuelle, ces memes hommes se monlrent vicieux el mechants ils seront,
apres expiation, piinis encore dans leur reincarnation. Ainsi sont les pauvres,
les malheureux et les infirmes; ils expient des fautes ou des crimes d’une
existence precedenle ; s’ils se montrenl vertueux et bons, ils renaitront
apres leur morta une de.Ainee heureuse et forlunee ».

Le Lrttre : « Ainsi done, ce qui nous arrive dans cette vie n’est que la conse-
quence des nos actions de notre precedenle existence? »

Le Roi : « Oui ; et e’est ce qui explique que des enfants, des adolescents, des
faibles, qui n’ontpu encore se rendre coupables d’aucune faute, sont victimes
d’accidents terribles; qu’ils sont tues par des buftles ou des tigres; ecrases
par des chars; noyes dans les fleuves; ils expient. Et quant d’aulres enfants,
faibles aussi, ou sans aucun merite, succedent a un roi, recoivent un riche
heritage, ou bien obtiennent d’eclatants succes d’eludes, ils ne font que
recevoir inconsciemment une recompense qui leur est due ».

Le Lettre : (c Vous m’avez dit que les purs vont au Ciel et ne transmigrent
plus et que les pires damnes ne peuvent davantage renailre dans la condition
huinaine ; ainsi done il n’y a parmi les hommes, sur la terre, ni gens tout a
fait vertueux ni gens tout a fait criminels » ?

Le Roi : « Les hommes, sur la terre, sont des etres en voie de transformation;
les uns, ceux qui pratiquent la vertu, s’epurenl par les transmigrations et par-

14', 'ocr', 'review', false),
(249, '212', 'https://archive.org/download/lerituelfunerair00dumo/page/n249.jpg', '7^

212

REVUE INDO-CHINOISE

Fig. 112. — f.e Bodhisatwa Dia-lang (Ksitlgarbha)
accompagtii! de Muc-Uen (Slaudgalyayana).', 'ocr', 'review', false),
(250, '213', 'https://archive.org/download/lerituelfunerair00dumo/page/n250.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

213

. 113. — Qican-am, la diesse de la Misdricorde ; entre le Garfon d''Or et la Fille de Jade.', 'ocr', 'review', false),
(251, '214', 'https://archive.org/download/lerituelfunerair00dumo/page/n251.jpg', '214

REVUE INDO-CHINOISE

viennent a la felicite supreme, c’est-a-dire a la connaissance de la Verite
absolue. Ils ne renaissent plus et restent de purs esprils. Les autres se per-
dent ; et ils arriventa ne sorlir de I’Enfer que pour decroitre a chaque trans-
migration, et descendre jusqu’aux plus infimes degres dans I’echelle des elres
vivants )).

Lc Lettre: cc Si, apres une existence, le Ciel oblige ceux qui n’ont pu echapper
a la transmigration, a renaitre de nouveau sur la terre, il y a la une injustice
pour I’homme vertueux; car, s’il esl avantageux pour le coupable de revivre,
atin de se corriger, I’liomme vertueux pent considerer la renaissance commc
une punilion » ?

Le Boi : « C’cst pour cela que les hommes renaissent dans des conditions dif-
lerentcs ; et que cbacun retrouve temporairement, dans sa vie terrestre, un enfer
on un paradis selon ses meriles. De plus, lesoin de son propre perfectionnemenl
est laisse a I’homme ; et, bien que tout nous vienne du Ciel ou par sa volontc
il de[)end seulement de I’homme de se sauver ou de se perdre ».

Le Lellre : « S’il en est ainsi, le Paradis et I’Enfer ne sont pas seulement dans
le Ciel, et dans les entrailles de la terre, ils sont surtout dans le coeur de
I’homme » ?

Lc Boi : « Tu I’a dit. Et tu es reellement un Serviteur du Bouddha » !

A ce moment, leJuge vint direauRoi: « Sire, un grand nombre d’aines
attendenl leur jugement » ; et il lui remit quelques I''euilles ecrites.
Le Hoi les examina, puis, levant la tete, il dit : « Sur le nombre inscrit
sur ces feuilles, en voici sept cent cinquante-deux qu’il convient de ren-
voycr en transmigration ; conduisez-les au Souverain du Pavilion-Oriental
^ ^ ^ ■ Trois autres seulement ont obtenu de monter au Ciel; je vais

proclamer leurs merites. » 11 hit ce qui suit :

1°; Lieu tin. — « Celle sainle femme pril, un jour, la chair desa main pour en
confeclionner une medecine, qui guerit sa mere malade; elle donna tout son
bien aux bonzeries ; elle fit construire, de ses deniers, un pont sur une route
frequentee ; son coeur et sa bouche ont toujours conserve la plus grande purete,
et elle a observe pendant cinquante ans la Loi bouddhique ».

thaug. — « Il praliqua I’amour filial et fraternel, et le respect de ses
superieurs et de ses aines ; il honora les Saints et les Genies; il fut charitable aux
malheureux; il donna inille barres d’or aux pauvres et ne voulut jamais rien ac-
cepter d’autrui. 11 a nourri, dans un temps de disette, trois cents hommes a 1^
fois et sauve la vie a trenle families ».

3°; Trifoiuj qnaug din. — « Lellre du pays de Vu-lanh. — Malgi''e sa pauvrele,
il consacra sa vie au bien de ses semblables ; il composa deux cents livres reli-
gieux, pour exhorter les hommes a la vertu; il fut un ami fidele et devoue; il ne
pria jamais ; il ne jeiina pas ; mais sa conversation et son exemple, comme les
enseignements du Bouddha, enlrainerent les hommes vers le bien ».', 'ocr', 'review', false),
(252, '215', 'https://archive.org/download/lerituelfunerair00dumo/page/n252.jpg', 'RITUEL FUNfeAIRB DES ANNAMITES

215

Le Roi Diem (1) ecrivit quelques caracteres sur une tablette, qu’il fit porter
au Prefet du Pavilion Oriental. II lui disait ; « Ces trois personnages sontdignes
de recevoir le Lotus ; faites-les conduire au Ciel par le Garcon d’Or, et par la
Fille de Jade ». II se fit ensuite presenter ceux qui devaient descendre aux En-
fers; et le Juge les amena successivement devant lui, en accompagnant chaque
presentation de la lecture d’un acte d''accusation.

lo; « Dw; orignaire 6e Chdu-hoang ; Cet homme fut regu deux fois aux
examens litteraires; il devint Sous-Prefet de Tu-thuy et, plus tard, Ministre de
la Justice, des Finances et de I’lnterieur. Au cours de ses fonctions. Dir ne fit
qu’opprimer ses subordonnes ; Sous-Prefet, il se fit remarquer par sabrutalite;
Mandarin de la Justice, il condamna injustement treize personnes ; charge des
finances, il vola le Tresor ; Ministre de I’lnterieur, il commit les plus grands
crimes sans jamais ressentir un fremissement de honte, ni une hesitation ; il
exigeait toujours de I’argent deses subordonnes, et usait de son pouvoir pour aug-
menter son tresor et son prestige, au detriment de son pays. Nous le condamnons
a expier ses forfaits dans I’enfer A-Dja ; il ne renaitra pas sous la forme humaine ».
Le condamne se leva et dit au Roi : « Je vous conjure d’avoir pitie de moi ;
quand je vivais, j’etais un despuissants de mon pays »! — « Mais,aujourd’hui, tu
es un miserable »! repondit le Roi. « Si les hommes, sur la''terre, n’ont considere
en toi que le grade, je ne considere, moi, que tes merites. Que vaut ici cette
qualite de puissant de la Terre » ? Il commanda a un diable de le frapper
rudement avec un baton de fer. Sic se leva encore une fois et dit : « Pendant
ma vie. j’ai jeune et j’ai recite souvent la priere a Chudn-Be''^ #».Le Roi
lui repondit ; « Tu as jeune, tu as prie par ostentation; dans le but de tromper
par une apparente piete ; mais tu n’as jamais compris la signification de ces
deux mots : ChMan-Be. Celui qui veut obtenir la richesse, la noblesse,
la posterite et la longevite, etudie le Cdm-wng (2) et dit la priere a Chudn-
Be ; mais il doit avoir le coeur pur et etre exempt de mauvaises pensees.
Comment un criminel pourrait-il dire des prieres » ? — Les demons s’empa-
rerent de lui et le conduisirenl dans I’enfer A-Dia.

2”; « Tan, du paysde Hang dw&ng. — Docteur es-lettres, Prefet de Thdi-
nguyen. Get homme a viole les lois du royaume ; il a fait tuer un grand nombre
de personnes. Apres trois ans seulement de magistrature, il avait vole trois cent
mille ligatures ; de plus, il a conspire centre le roi. Dans son existence
precedente, il etait bonze ; il fit alors beaucoup de bien et construisit,
tout seul et sans argent, des routes dans la montagne ; ce fut en recompense
de ces merites qu’il obtint de transmigrer, et de parvenir a la qualite
de Docteur et de Prefet; mais la, il se montra ingrat envers le Ciel ».

(1) Diem vifo-ng yama.

(2) Cam wng thien livre taoiste.', 'ocr', 'review', false),
(253, '216', 'https://archive.org/download/lerituelfunerair00dumo/page/n253.jpg', '216

REVUE INUO-CHINOISE

se leva pour presenter sa defense: « Helas ! dit-il, je confesse mes fau-
tes ; men coeiir elail aveugle; j’ai meconnu le Giel, mais je me repens. J’ai en-
core clans mes colTres vingt mille barres d’or; voire Palais est presque mine,
je donnerai dix mille barres d’or pour le reconstruire et je distribuerai le resle
pour nourrir les pauvres ames ». Le Roi lui repondit : « II est trop tard pour et
repentir; etl’offre de Ion argent vole, pour reparer mon palais, prouve la per-
versile. Les pauvres ames qui sont ici sont celles de condamnes quiexpient ; elles
n’ont qiie faire d’aumones. Si tu avais distribue cet argent pendant ta vie, tu
aiirais rachete une parlie de les faules; mais les biens dont tu paries net’appar-
lienncnt pas. Les ames de ceux qui sont morts par ta fante, se sont reincarnees
dans tes [iropres enfants ; qui, apres ta mort, out perdu loute ta fortune au
jeii, Tes gargons deviendront des voleurs, et tes lilies des prostituees; les uns
et les aulres deshonoreront ton nom ». Le damne, en entendant cela, se mit a
pousser des cris ; un diable lui ecrasa la lele d’un coup de baton de cuivre et
rontraina en enfer.

3o; « y/eu, dupaysde Chdii-hoang. — D’abord Secretaire, puis Sous-Prefet, il
mourut subitement pendant un voyage. Des Page de dix-huit ans, il commit de
nombrcux mefails. Il vola le people; vendit la justice ; spolia des heritages,
et extorqua ainsi deux mille barres d’or. — 11 est condamne a bouillir
dans I’huile, atin d’expier ses forfaits; il sera ensuile precipile dans Tenfer
A-Dja )). Le damne s’agenouilla el dit : « J’ai toujours entendu dire aux
anciens, que le Mandarin pauvre pouvait accepter I’argent qu’on lui oflrait
parcc que, afin d’honorer sa charge, il devait vivrc largemeni; bien trailer
ses amis; soulager les pauvres et faire des presents a ses superieurs ».
Le Hoi repondit : « Cela signifie que celui qui recoil doit restituer. — Si tu fais
I’aumone ; si tu Iraites largement les amis; si tu donnes I’abondance a tes
parents, tu peux recevoir ce qu’on t’offre ; et dix mille barres d’or, ainsi recues
et depensees ne t’auraient pas amenees ici ; mais I’or que tu possedais, tu
I’as extorque aux particuliers ; tu I’as vole a I’Etat. Une sapeque, volee
ainsi, constitue un crime. Tu es justement puni ». Mais le damne s’ecria :
« A quoi m’ascrvi, sur la terre, de sacrifier aux 7’<xm Bao (i), et de demander
la protection des Saints ? Je suis trompe par le Rouddha ! Ou est le Bouddha?
pourquoi m’abandonne-t-il «? — Le Roi reprit : « Ce damne a merite une
aggravation de peine; qu’on le frappe dix fois sur le visage »; et il ajouta :
« Le Rouddha est au Ciel ; sous le Ciel se trouve la Terre, sous la Terre se
trouvent les Eaux et sous les Eaux les Enfers. Le Dieu du Ciel ne protege
pas les damnfe. La priere hypocrite d’un fourbe ou d’un criminel n’est pas
entendue du Rouddha ».

4“ ; « C/iti ; originaire du pays de Bong-tan, demeurant a Han khdu. — Cet
homme etait comraergant el fondeur d’argent ; il en falsifiait communement

(Ij Tam Bao, les trois Tresors; liouddlia, Dliarma et Sangha; c’est-a-dire : le Bouddha, la
Loi et le Clerge.', 'ocr', 'review', false),
(254, '217', 'https://archive.org/download/lerituelfunerair00dumo/page/n254.jpg', 'RITUEL PUNERAIRE DES ANNAMITES

217

Ip litre, et causail ainsi un gros prejudice a tout le monde. Un marchand de
Ke-lhuy lui confia cent trente-deux onces d’argent pour les fondre en lingots;
il en deroba la moitie qu’il remplaga pardu plomb. Le marcband, quand il s’en
apergut, mourut de colere ». — Chu fut condamne a brider pendant un mois
dans la Ville de Feu, et a expier ensuite dansl’enfer A-Bia.

5" ; « Tieu, ne au village de Trinh yia, du buyen de Md thank. — Get bomme
elait soldat ; il ne cessa d’exciter les gens a se bair ; il fit plaider un neveu contre
sa tante et deroba, a cette tante, cinq barres d’or qu’il remit au neveu ; la
femme en mourut de chagrin ». Il fut condamne a expier dans I’enfer de la Mon-
tague des Epees. Le damne s’adressa au Roi : « Ayez pitie de moi, dit-il; j''ai,
pendant toute ma vie, observe la loi bouddhique et me suis abstenu, pendant
sept ans, detuerdes anirnaux ». Le Roi I’interrompit : « Que parles-tu de la
compassion envers les anirnaux, toi qui a fait tant de tort aux hommes !
Tu as epargne des betes, mais cela ne peut te faire pardonner tes crimes!
Tu I’es montre bumain, maisc’etait pour tromper tes semblables. Toute-
fois, je veux bien commuer la peine ; tu renailras mais en qualite
de mendiant aveugle et muet. Je te donne ainsi le moyen de racheter tes
lautes)).

6o ; (( T/iia, ancien Employe de Prefecture. — Pendant toute sa jeunesse, il ne
songea qu’a abuser de ses avontages physiques, pour tromper les fdles et pour
suborner les femmes; les viols qu’il commit sont innombrables. Quand les
femmes ou les fdles lui resistaient, il les faisait prendre par les soldats
du Prefet, et mettre en prison. 11 s’adonna ensuite a I’ivrognerie ». — Le
Juge continua, en s’adressant au Roi. « Get homme est un grand pe-
cheur, mais il fut aussi un fds pieux ; sa mere, agee de soixanle ans,
etait alteinte d’une maladie grave; il la soigna avec le plus grand de-
voument, goutant a I’avance tous les remedes qu’elle devait prendre.
Sa punition peut etre diminuee, en raison de sa piele filiale ». Le Roi
dit : « I’Empereur du Giel condamne la luxure, mais il recompense les
bons fils ; nous renvoyons celui-ci en transmigralion surlaterre ; il deviendra
line chanteuse prostiluee et miserable, et il sera ainsi puni par ses propres
vices ».

7“ ; (( Ngo, natif du village de Clio cwonig. — Get homme fut d’abord
un bon ctudiant ; mais, ayant echoue a ses examens, il s’etablit avocat et
entreprit de s’occuper d’affaires pour le compte des parliculiers. Le Roi
dit: (I Jusqu’ici, j’ai rencontre souvent des avocats justes et vertueux ;
mais il en est qui sont stimules par le desir de gagner beaucoup d’or, et
ceux-ci entretiennent a dessein la discorde enlre les gens ». Le damne
repond it : « Je n’ai fait qu’executer les ordres de mes clients ». Le roi
reprit : — « On n’est pas toujours recompense ou puni pour le bien ou le
mal que I’on a faif mais pour I’intenlion que I’on a eu de bien ou mal faire,
et pour les sentiments que I’on a ressentis en executant la volonte desautres. Le', 'ocr', 'review', false),
(255, '218', 'https://archive.org/download/lerituelfunerair00dumo/page/n255.jpg', '218

REVUE INDO-CHINOISE

poignard n’est pas coupable de I’assassinat. Mais, chaque fois que lu as
ecrit des Memoires pour les autres, tu as apporte dans leur redaction
toute la mechancete possible, et lu as envenime des causes que tu aurais pu
apaiser. Ton encrier est devenu un lac de sang; ton pinceau une lance aceree.
line page d’ecriture te suffisait pour ruiner autrui; avec une seule ligne d’ecri-

ture, tu conduisais
un homme a la
mort, Ta langue va-
lait une epee tran-
chanle;en raison de
I’argent quetu avais
recu, tu defendais
tanlol I’innocent
tantoL le coupable ;
et quand tu etaisap-
pele a defendre le
coupable, tu allais
jusqu’a insulter I’in-
nocent. — .Qu’on le
traine a I’enfer de
Smi-Trang; qu’on
luiouvrele venire el
qu’on en lire les
enlrailles ».

8o; « Tran; du vil-
lage de Ke thug. —

Get liomme est un
voleur. — Pourquoi,
dit le Roi, as-tu
vole ? — Ilelas !
repondit le malheu-
reux, j’ai ete pousse
au vol par la misere;
je n’ai jamais ete
autre chose qu’un
pauvre homme, et
j’ai beaucoup tra-
vaille ; je ne sais
pourquoi, quand les
recolles etaientbon-

nes pour les autres, mes rizieres etaient loujours ou Irop seches, ou noyees;
il me fallait nourrir mon pere et ma mere en plus de ma propre famille ;
la depense etait grande, les ressources roodiques. Un jour, ma femme et
mes enfants mourant de faim, et le Mandarin exigeant I’impot, j’ai vole.

Fig. 114. — Le pavillon', 'ocr', 'review', false),
(256, '219', 'https://archive.org/download/lerituelfunerair00dumo/page/n256.jpg', 'RITUEL FUNBRAIRE . DBS ANNAMITES

219

Siiis-je done le seal voleur? II n’est pas, sur la terre, un Mandarin qiii ne
soil plus voleur que moi)). — ((Get homme, dit le Roi en s’adressant an
.luge, avoue son crime avec franchise et il dil la v4r.le ». Lejuge repondit: « Oui,
et meme il ne la dit pas tout enliere. Tran demeurait au pays de Mi-
linh, et e’est pour avoir depouille un marchand qu’il fut arrete. Conduit

devant le magistrat,
ilpresenta lui-meme
sa cause et fut si
eloquent que, bien
qu’il accusat toutles
assistants, y compris
le .luge, d’etre plus
voleurs que lui, il
fut mis en liberie.
— de plus, le Man-
darin rassembla ses
Employes el leur
dit : Ce voleur, qui
sort (fid, a (lit vrai'',
nous sommes tons
des voleurs, mais,
comrne nous ne pou-
vons nous condatn-
ner nous-mernes, il
nous faul nous cor-
riger. — Les Em-
ployes repondirenl:
Nous reconnaissoiis
volontiers que nous
sommes des voleurs ;
mais, tout lemonde
vole, el il nous pa-
rait impossible de
faire aiitremerd. —
Tran, qui elait reste
pres de la porle du
preloire, s’appro-
cha alors et dit :
Prenez conseil des

Bonzes, qui sont des Sages el des Saints. — Les Employes et le Mandarin
prirent conseil d’un religieux, et ils revinrent a I’honnelete ; bien plus, vingt
d’entreeuxse brent religieux ». — Le Roi dit: cc Tran a commis une faute grave
mais il a, par son attitude et par ses exhortations, decide la conveision de vingi

DE LA TRANSMIGRATION', 'ocr', 'review', false),
(257, '220', 'https://archive.org/download/lerituelfunerair00dumo/page/n257.jpg', '220

REVUE INDO-CHINOISE

pecheurs ; il a ainsi rachete sa peine. — Le chatiment ne saurait etre le meme,
pour un riche qui vole par depravation et pour un pauvre''qui vole par necessite.
Nous decidons que Tran sera renvoye sur la terre, ou il transmigrera sous la
forme d’un Bonze. II ira expier ses fautes, comme Solitaire^ a la montagnede
Thien-thai ».

00; (( Trang in.6, originaire de Van dip&ng. — Get homme, dit le .luge, n’a
commis aucun grand crime ; il n’a ni vole le bien d’autrui, ni lue son
semblable. Mais il a ete pendant toute sa vie un joueur et un paresseux; il a
laisse soulTrir et mourir, de froid et de besoin, son pere et sa mere ». — Le roi
dit: (( La paresse est I’origine de loutesles passions, la cause de tousles mefaits.
Levoleur, I’assassin, ne sont pousses au crime que parce qu’ils ne veulent pas
travailler, el qu’il leur fautneanmoinsse procurer des aliments et des vetements;
c’est pourquoi les premieres etlesplus importantesvertus sontle travail el Teco-
nomie. Ton crime n’est rien en lui-meme ; mais il est monsfrueux par ses conse-
quences, puisqu’il a entraine la mortde tes parents. Tu seras conduit d’abord
en Enfer, oul’on t’arrachera les entrailles ; puis, ton ame retournera sur la terre
pour animer le corps d’un pourceau, dans la maison meme de ton pere que
j''ai fait revivre comme Mandarin militaire ».

10°; uPhiao-ng, du pays de Quoc chan. — Cetbomme, age decinquante-et-un
ans, vient d’etre tue par un buffle. Il fut pendant sa vie d’une grande avarice et,
dans les annees de disette, ne donna jamais de riz aux pauvres ; de plus, il
lit du commerce avec les Elrangers ». — « Le crime d’avarice est plus grave
que I’homicide », dit le Hoi. — Le damne s’ecria : « .le me repens de ma vie
passee et je demande a renaitre ; je m’engage, pour racheter mes fautes, a
distribuer aux pauvres la moitie de mes richesses ». — Le roi repondil: « Tes
richesses n’existent plus ; ton fils^ dcpuis ta morL a perdu tout ton argent ».
Aces mots, le damne fondit enlarmes: — « A quoi done ont servi toutes les
privations queje mesuisimposees »? disait-il. « Avenir en Enfer, reponditle Juge;
lu passeras un an dans I’enfer des demons affames ; de ceux dont la Louche n’est
pas plus grande qu’un grain de riz, et dont le ventre a la ciipacite d’un tonneau ;
tu relourneras ensuite sur la terre, ou tu vivras en mendiant deguenille et
famelique ».

11°; on amena alors deui''C prisonniers accouples ; Tun se nommait Boan et
etait originaire de Qid ctiac, I’autre se nommait Ly, el venaitdu chau de Tan.
tt Le premier etait Medecin et, par imprevoyance ou par ignorance, il fit mourir
onze de ses malades. En outre, il mangeait ordinairementde la viande de buffle,
ce qui est un crime religieux ». — 11 fut condamne a renaitre onze fois sur la terre
sous la forme d’un buftle^ afin d’expier a la fois son crime, envers les buffles et
envers ses clients. « Le second etait Agent matrimonial. Il agit, dans cette
profession, avec la plus grande indelicatesse. Il se plaisait a unir ensemble des
gens d’age ou de condition dissemblables ; il Irompait les honnetes filles et les
amenait a vivre en concubinage ; il s’arrangeait pour que, a leur insu, la jeune', 'ocr', 'review', false),
(258, '221', 'https://archive.org/download/lerituelfunerair00dumo/page/n258.jpg', 'RITUEL FUNBRAIRE RES ANNAMITES

221

fille epousM un vieillard et la vieille femme un jeune homme, ce qui faisait des
menaces malheureux jusqu’a la mort. II fit ainsi mourir de desespoir sepl
personnes ». Le Juge le condamna aavoirla langue arrachee et les dents brisees
a coups de marteau.

12o ; une femme parut ensuile ; elle se nommait Thien man nang et etait du
village de Gia ngw ; elle etait accusee d’avoir manque de respect envers les pa-
rents de son mari. — Le Roi des Enters dit : « Ge crime est horrible ».
— « Ayez pitie de moi ! disait la pauvre femme. J’ai ete une fervente boud-
dhiste; j’ai jeune, j’ai fait I’aumone ». — a Rien, reprit le Roi, ne pent excuser
le crime d’ingratitude envers les parents de son mari; tes prieres abaisseront
seulement la peine d’un degre, c’est-a-dire que tu ne seras pas broyee dans
le mortier de pierre ; mais tu n’en seras pas moins livree a I’Enfer, et lu
ne renailras pas a la forme humaine ».

i3o ; Chu tw nang ; fille de mauvaise vie, de la Prefecture de Thua thien,
accusee du meurtre d’une servanle, fut ensuite amenee. — Le Juge expliqua
sa vie dissolue et les circonstances du meurtre. — Le Roi des Enters dit : « La
femme doit etre pure et douce, tu as ete impure et mechante, Tu n’a pas eu de
bonte ; tu as prostitue ton corps pour gagner de I’argeritparce queta paresse ne
te permeltait pas de le demander au travail. Tu as compromis ta reputation et
celle de tes parents ; tu fes abaissee au-dessous de la bete et, dans un acces
de colere , tu as tue la servante. Tu expieras dans la chaudiere d’huile bouil-
lante, et tu ne renaitras point a la forme humaine ».

14o; Thanh xwu nang. — « Originaire de Thang dm. Pendant sa vie, elle
a desespere ses amis et ses voisins par sa mechancete ; elle a partout
produit la discorde et la division. Un jour, ayant calonmie une jeune fille,
celle-ci, desesperee, se pendit. Elle excitait ordinairement les femmes veuves a
se remarier. Elle a donne le jour a cinq filles, et elle les a success! vemen I
noyees afin de n’avoir pas a les nourrir ». — Le Roi des Enters dit a celte femme:
« Tuer un bomme est un crime ; mais tuer ses propres cnfants est un forfait qui
revolte le Ciel et la Terre. Tu seras punie pour chaque enfant comme
si tu avals tue deux hommes. Tu seras confrontee avec tes victimes avant
de subir ta peine; puis, on te conduira en Enter, et les demons t’arracheront
la langue et les entrailles ». — Le damne s’agenouilla et dit : « Ce n’est pas
avec de mauvaises intentions que j’ai excite des veuves a se remarier ; je
n’ai convaincu que des veuves jeunes, pauvres et sans enfants ; je ne pensais
qu’a les sauver de la misere ». — Mais le Roi, I’interrompant, lui dit :
« Tais-toi, tu blasphemes! une veuve ne doit jamais se remarier; dut-elle
mourir de froid et de misere ».

15° ; XAd servante. — * Cette domestique, dit le Juge, se con-

duisit tres mal et se fit par son infidelite execrer de ses maitres ; elle
gatait a dessein les aliments ; gnspillait le riz ; reclamait a son maitre
une ligature quand elle n’avait depense que dix sapeques ; calomniait les', 'ocr', 'review', false),
(259, '222', 'https://archive.org/download/lerituelfunerair00dumo/page/n259.jpg', '999

tlEVUE iNDO-CiilNOlSE

autres domestiques et debauchait tous les garcons de la famille. Elle eul Irois
marls ». Le Roi dit : « Dans une vie anlerieiire, tu avals deja fait beau coup
de mal; et c’est en punition que tu avals ete appelee a renaitre en qualite de
domeslique. Tu cxpieras dans I’Enfer et tu ne renaitras pas a la forme
liumaine.

16“; Lwu that nang ; femme d’un commerfant de la V\\\& Que lam. —
« N’ayant pu, jusqu’a I’age de quarante ans, donner d’enfanls a son marl,
celui-ci voulut prendre une concubine afin d’avoir d’elle un heritier, qui perpe-
tual sa lignee et prit soin, apreslui, du ciilte des ancetres ; mais sa femme,
acariatre el jalouse, refusa de la recevoir. 11 diU done, pour garder la paix dans
sa maison, epouser secretement une femme de second rang qu’il relegua dans
une maison voisine. Salemme legitime, ayant appris cela, incendia la maison
el I’autre femme fut brulee vive ». — Le Roi des Enfers dit : ft Qu’esperais-tu
done, en empechant ton mari de prendre une seconde femme alin d''avoir des
eiifanls? et pourquoi as-tu tue celte femme))? Liau that repondit : « Le mari
qui n’a pasd’enfanls a le droit de prendre une seconde femme ; d’oii vient que
la femme qui n’a pas d’enfants n’a pas le droit de prendre un autre mari »? —
« Tais-toi, inlerrompil le roi ; la bonte n’a pas de prise surtoi, la raison t’aban-
donne. Tu renaitras el tu deviendras une vieille prostituee; tu mourras de mala-
die lionleusesur la voie publique, et les chienset les pource.aux deebireront ton
cadavre ».

17“; T/nfi native de Hieugiang. — Elle etait femme de second rang d’un
veuf nomme Chu. A la mort de son mari elle restaseule, avec les jeunes enfanls
de la femme de premier rang et les siens. Cette malheureuse entreprit
alors de miner les enfanls de la premiere femme, au benefice des siens ;
elle prit I’habilude de les maltraiter et de les revetir d’habits sordides ; con-
servant les vetemenis de soie pour ses propres enlants. Le fils aine de son
mari s’etant marie, elle calomnia sa femme el voulut la faiie mourir. Le Roi
dit : ft Les enfanls de ton mari te consideraient comme leur propre mere, et tu
les as brutalises ; il n''y a pas sur la lerre un seul animal qui agisse de cette
facon. Aussi, vas-tu renaitre sous le forme d’un poisson ». Le Juge intervint
et dit ; « Cette femme, vers la lin de sa vie, s’esl repentie ; pendant trois ans
elle a pratique le jeune bouddhique el elle a sacrifie au culte de Ri-Ba (1) ». —
ft S’il en est ainsi, repondit le Hoi, elle ne renaitra pas parmi les poissons,
mais elle revivra en qualite domestique de la bru de son mari ».

18“; quinze Bonzes s’avancent entremblant. — Le Roi des Enfers prit un pa-
pier et lut : ft Ces bonzes ont viole les preceptes et meconnu les disciplines. Je
vous prie deles examiner et de lesfaire condamnerpar votre Tribunal. Les Bonzes
deviennent de plus en plus licencieux ; a peine, aujourd’hui, s’en trouve-t-il

(1) Ri-Ba, ou A-Bi-Ba, est AmitAbha ; voy. p. 154, note 1.', 'ocr', 'review', false),
(260, '223', 'https://archive.org/download/lerituelfunerair00dumo/page/n260.jpg', 'tllTtJEL FUNERAIRE DES ANNAMITES

223

deux par mille qui atteignent a la B6-Be. » — Le Roi posa le papier et
ajoula ; « G’est le saint bouddha Thich-Ga (1), votre maitre, qui vous de-
nonce a mon tribunal)). — c( Soyez indulgent, dirent les bonzes, nous nous
repentons ». — « 11 est trop tard, poursuivitle roi des Enters; vous devez d’abord
etre juges et condamnes. Quand vous aurez expie, vous parlerez de votre
repentir. — H y ft sur la terre des bonzes de meiites dilTerents, car tons
n’ont pas embrasse la vie religieuse par vocation. 11 en est qui se font
religieux pour se soustraire a leurs parents ; ce sont les plus coupables ;
d’autres, pour echapper a une mauvaise reputation ; d’aulres encore, pour
n’avoir a s’acquitter d’aucune charge, d’aucun devoir envers I’Etat : comme
la corvee, I’impot et le service militaire. 11 en est qui recherchent seule-
ment le silence et la tranquillite du cloitre, favorable a leur indolence.
L’ambitieux se fail religieux, quand il ne pent satisfaire son ambition dans le
monde, et qu’il espere acquerirquelque reputation religieuse. Les paresseux, les
gens dissolus qui ontgaspille leur jeunesse et leur fortune, el qui ne peuventplus
ou ne veulent plus se metlre au travail, se retirent dans lesMonasteres. Enfin, les
gens degoutes de la vie mondaine; les desabuses des joies et des honneurs; les
philosophes et les sages, embrassenl la vie religieuse; ces derniers, seuls, sont
reellement des Sainis. A laquelle de ces categories de religieux appartenez-
vous ))? Ils repondirent: « A celleque vous venez d’eniimerer en dernier lieu; nous
avons reconnu la vanite des biens lerresires, et nous avons cherche des conso-
lations et des esperances dans la retraite etdans la priere )). — « Vous mentez,
dit leRoi.)) - — llcommanda alors a ses demons de les conduire devant le miroir
des ames, qui reflele les plus secretes pensees ; el Ton vit qu’aucun d’eux
n’avait ete sincere. Trois d’entre eux etaient ivrognes et gourmands; un autre
avait etelibertin et les autres avaient vole le bien d''autrui. II en restail ti''ois,
qui, pour n’etre pas pour cela vertueux, etaient cependant moins coupables
que les autres. — Le Juge rendit sa sentence : « Le bonzes qui a peche par
luxure descendra dans I’Enfer ; les trois bonzes ivrognes et gourmands subiront
trois transmigrations successives en qualite de pourceaux; ceux qui ont ete
avides du bien d’autrui transmigreront trois fois en qualite d’ancs. Les trois
bonzes les moins coupables, eu egard a leurs prieres, et au jeune bouddhique
qu’ils ont fidelement observe, retourneront sur la terre en qualite de religieux,
afin de se corriger de leurs defauts )).

18° ; Van mong. « II etait d’abord batelier sur le lac Phong dw&ng ; un
jour, qu’il transportait d’une rive a I’autre un voyageur qui avait de I’argent
sur lui, il tua ce voyageur, lui vola trente-cinq taels et precipita son cadavre
dans le lac. Les autorites I’ignorerent et il ne fut pas puni; le malheur,
neanmoins, s’abattit sur lui : il perdit son bateau, qui etait son seul bien,
et il tomba dans la misere. Se repentant alors, il voulut raclieter son crime;

(1) Thich-ca, Sakyamouni.', 'ocr', 'review', false),
(261, '224', 'https://archive.org/download/lerituelfunerair00dumo/page/n261.jpg', ':224

REVUE INDO-CHINOISE

il se mil a la recherche de toutes les creatures en peril, afm de les arracher a
la mort. De plus, il ramassa tous les papiers imprimes ou ecrits qu’il
trouva sur les chemins, dans le but de les sauver de la profanation. Pen-
dant vingtans il fit penitence; il jeuna souvent et pria le Bouddha ». Le Roi
lui dit: Tu as su racheter par ta piete et tes bonnes actions le crime que
tu as commis; In as ete un pecheur repentant et lu as expie; to es
pardonne » .

19°; Han; jeunehomme de quatorze ans. — ((Quel crime a done commis cet
enfant, demanda le Roi, pour descendre aussi jeuneaux Enfers »? Le Juge repon-
dit: « Malgre son jeune age, cet enfant fut un grand criminel; il a refuse I’obeis-
sance a ses parents; il les a injuries et maudits. De plus, ila foule aux pieds des
livres imprimes et a profane ainsi 37.500 caracteres ». — ff Ce sont la des
fautes Ires graves, dit le Roi ; conduisez-le dans la Forleresse de Feu ; il ne
renaitra plus sur la terre a la forme humaine ».

''20“; trois damnes se presentent ensemble ; I’un, nommeC/m, avail Ine des
buttles ; I’autre, nomme Than, avail lue des chiens ; le troisieme avail lue des
pores. — Le Roi, sans les interroger, dit : « Conduisez ces trois criminels
dans I’enfer de la Montagne des Epees ». — Celui qui avait lue des pores leva
les mains vers le Roi, et lui dit en pleuranl : (( Ayez pitie de moi ! J’ai peche
centre la Loi bouddhique entuant des pores, rnais j’ai Jeune pendant trois ans.
De plus, le crime de luer des pores n’est-il pas moins grave que celui de tuer
des bullies et des chiens »? — Le roi hii dit; « Dour qui as tu jeune » ? — « Pour
ma mere, repondit ledamne. » — « Bien que ton crime soit grave, repril leRoi,
ton coeur esl bon ; lu as pratique la piete tiliale. iMais comment, avec d’aussi
bons sentiments, as-tu ose luer des creatures » ? — 11 repondit : (( Mon pere m’a
enseigne le metier de charculier; il me disait sans cesse: on n’eleve des pores
que j.our les manger ; ce n’est done pas un crime que de les tuer, e’e.^t
line profession. Les charcutiers doivent alimenler les nommes qui mangent
du pore. — J’invoque voire pitie » ! — « Quelles prieres avais-tu I’habitude
de reciter »? demanda encore le Roi? — (( La priere du Bol de Sang». (i)
« C’est une priere toute puissanle, dit le roi ; si on y ajoute la priere aux
Kim-ciro-ng, non-seulement Don peut soulager le sort de sa mere dans I’autre
monde, mais aussi celui de ses ancetres pendant trois generations. Eu egard a
ta piete, et surlout a la priere du Bol de Sang, je le pardonne d’avoir tue
des pores el te renvoie en transmigration en qualile d’homme ».

Puis, se relournant vers les deux bouchers, le roi des Enfers ajouta;
(( La buffle cullive la riziere atin que Fhomme y fasse croitre le riz ;
sans le buttle, Fhomme ne pourrait vivre. Le chien garde la demeure, il delend
la maison cl les biens de la famille quand le maiire e.''t dans la riziere ;', 'ocr', 'review', false),
(262, '225', 'https://archive.org/download/lerituelfunerair00dumo/page/n262.jpg', 'RITUEL PUNERAIRE DES ANNAMITES

225

rhomme, s’il n’avait pas le chien, ne pourrait s’absenter de chez lui sans risquer
d’etre vole, et les faibles resteraient sans defense. Ce sont les animaux les plus
utiles a rhomme; comment avez-vousete assez criminels, assez ingrats pour les
tuer et pour donner leur chair en nourritureaux hommes? » Puis, s’adressant au
Juge, il lui demanda : « Gombien ces damnes ont-ils tue d’animaux? » Le Juge
repondit : « Ghu a tue soixante-douze buffles, et Tham a tue cent quatre-vingt-
sept chiens. — Alors, dit le Roi, je condamne Ghu a renaitre soixante-douze
fois sous la forme d’un buftle, et Tham a renaitre cent quatre-vingt-sept fois
sous la forme d’un chien. Quand ils auront accompli ces transmigrations, ils
descendront dans I’enfer des Diables affames ».

((Le nomme Ha, de Vu-tang, faisait sur la terre profession de geomancien ;
il determinait les emplacements favorables pour batir des maisons, elever des
temples ou creuser des tombes ; il a, par ignorance el par malveillance, rendu
un grand nombre de faux oracles ». Le Juge dit : « Geluiqui, voulant determiner
les endroits favoiables aux sepultures ou aux constructions, se trorape et fait
ouvrir le sol contrairement aux lois naturelles, risque d’ouvrir la veine de la
terre et de causer le plus grand prejudice au souftle vital universel. De plus,
il meconnait la puissance du Giel, et il mine des posterites entieres dans
leur bonheur et dans leurs biens. Get homme transmigrera dans le corps
d’un animal, autant de fois qu’il s’esttrompe dans ses determinations geoman-
tiques, et il sera linalement enferme dans I’enfer A Ti ».

Une femme, tres coupable, fut alors amenee par les diables ; elle se nom-
mait Trinh-Thi, et avait eteepousee par un nomme Uong, du paysde Giang-ha.
Gelte femme, dans une existence anterieure, avail acquis de grands merites ;
elle avail jeune, prie, secouru les malheureux el les affames ; enlin ede avail
pris le sang de son bras, pour en composer un remede qui avait gueri sa mere
d’une maladie grave. Elle fut done, en consideration de ces merites, renvoyee
apres sa morl en transmigration dans une lamille tres riche, et e’est alors
qu’elle fut epouseepar Long. Mais cetle nouvelle existence ne lut pas comme
la precedenle ; Trinh-Thi cleviat d’une mechancete extreme ; elle rendit son
mari malheureux, el tua les animaux rien que pour satisfaire son irritation.
Elle brutalisait ses domesliques : un jour, elle creva un oeil a un jeune homme
qui mourut de cette hlessure; un autre jour elle conlraignil une servante a
manger des aliments indigestes et cette femme en mourut. Puis elle en arriva
a les mutiler cruellemenl ; elle leur faisait couper le nez, les oreilles, pu
casser les pieds et les mains. Enfm elle joignit a tous ces mefaits le crime
d’avarice et d’usure; jamais elle ne fit la moindre aumone et elle preiait son
argent a un inleret excessif. Ghaque annee, le Genie de la cuisine dans son
rapport au Giel releva de nouveaux crimes de cette femme.

Le roi des Enfers dit; « Tuaspeche centre la loi des hommes elcontre la loi du
Giel ; tu n’as pas respecte ton mari ; tu as tue les domesliques ; tu as depasse
en ferocile les tigresses ; tu seras punie dans I''enfer A Ti, mais tu renaitras

Rituel funeraire 15', 'ocr', 'review', false),
(263, '226', 'https://archive.org/download/lerituelfunerair00dumo/page/n263.jpg', '226

REVUE INDO-CHINOISE

a nouveau pour expier ». Le Juge pril alors la parole et dil au Roi « : Voulez
vous determiner les conditions de I’expiation ? — Oui, repondit le roi, et il
prononra la sent nee ». « Cette femme, dit-il, est condamnee a transmigrer
quatre fois en expiation : la premiere fois, elle renaitra sous les traits
d’une servante, un homme abusera d’elle, et I’enfant qu’elle concevra sera
la reincarnation de sa premiere victime ; apres quatre mois de grossesse,
pendant laquelle I’enfant la fera atrocement soulfrir, elle deviendra folle et
s’ouvrira elle-meme le ventre avec un couleau. La deuxieme fois, elle renaitra
sous les trails d’une fille muette ; elle contractera une maladie honteuse,
mendiera pendant cinquante ans, deviendra voleuse de riz et sera tuee par
une servante. La troisieme fois, elle renaitra comme fille d ''une servante ;
quand elle atteindra I’age de huit ans, sa mere lui crevera les yeux, lui
coupera les tendons des jambes et la laissera mourir sur la route, oii les
chiens devoreront son cadavre. Ces trois transmigrations seront la punition de
ses trois homicides. Elle devra renaitre encore une fois pour expier ses torts
envers son mari ; nous verrons alors comment elle se comportera pendant
cette quatrieme existence ». La condamnee se mit a fondre en larmes et dit :
« La cause de tons ces malheurs est m )n mari; e’est lui qui m’a rendue mau-
vaise, par sa paresse el par son insouciance de la lamille el de nos affaires ».
Le Roi lui repondit avec severite; « Les femmes ont trois devoirs fondamen-
taux a remplir : le premier est d’obeir en loules circonstances a leur mari el de
le respecter; le deuxieme est d’obeir en toutes circonstances a leurs parents el
de les respecter, et le troisieme, apres la mort de leur mari, est d’obeir en
toutes circonstances a leur fils aine, et de le respecter comme le chef de la famille.
Ton mari etait un homme de bien, tu I’as maltraite ; de plus, lu as brutalise
tes domestiques ». La femme dil encore: « Je n’ai frappe mes domesliques
que parce qu’ils etaient paresseux et desobeissants ; qu’ils avaient Tinlelli-
gence obtuse et ne comprenaienl rien a mes ordres ». Le Roi repondit:
« Les gens de basse classe et les domestiques, qui sont des ignorants, ne
sauraient avoir la meme intelligence que les gens de qualite, qui sont
inslruits ; en outre, leur condition inferieure resulle d’une punition du Ciel
pour I’expiation de fautes qu’ils ont commises dans I’existence ou les exis-
tences precedentes. II convient done d’avoir compassion de ces malheureux,
de comprendre d’ou provient leur misere et leur inferiorile intellectuelle.
Si on les brutrilise, leur esprit, loin de s’ouvrir se referme de plus en
plus. Eux aussi, autrefois, ont appartenu a des families nobles et riches, et
c’esi pour avoir brutalise leurs domestiques qu’ils sont devenus, a leur tour,
serviteurs des autres ». Des diables survinrent alors, et ils entrainerent la
condamnee.

23° Trois autres inculpes furent introduits ; ils etaient accuses d’avoir fait
servir, a des usages profanes ou immondes, des papiers sur lesquels se trou-
vaient des caracleres imprimes ou manuscrits. Le premier s’appelait Chu ; il', 'ocr', 'review', false),
(264, '227', 'https://archive.org/download/lerituelfunerair00dumo/page/n264.jpg', 'RlTUEL FUNERAIRE DES ANNAMITEs

efail originaire de Hau-dwang , tenait une boutique de tleurisle, el vendait
aussi des vases el des accessoires en metal ; il avail I’habitude, pour
envelopper ses bouquets de tleurs, comme pour essuyer el frotter ses vases,
de se servir de feuillets de vieux livres. 11 agit de cette tayon pendant
vingt-quatre ans. Le deuxieme etait une femme, Khipo-ng-lhi, de la Sous-
Pretecture de Hieu-cdm; elle avail de nombreux enfants qui, tous, allaient
a I’ecole et faisaient, de retour a la maison, des copies de leurs devoirs;
tous les cahiers de ces ecoliers lurenl employes par cette femme, pendant
cinq annees, pour mettre dans les talons des souliers, ou bien pour incor-
porer a la chaux dont se servent les magoiis. Le troisieme se nommait Ma,
et il etait maitre d’ecole a Tao-dipo-iig ; pendant les vmgl-deux ans qu’il
exerca sa profession, il n’eut aucun soin oes vieux papiers provenant des
devoirs de ses eleves, ni des livres dechires ; il les employait pour essuyer
les meubles, pour allumer le feu de la cuisine ou bien pour allumer sa pipe.
Le roi des Enters s’adressa a eux et leurdit; « Le crime que vous avez corn-
mis esl d’une excessive gravite ; les papiers qui ontrecu I’empreinte del’ecrilure
sont sacres, car il n en estpas un seul qui ne contienne au moins un de ces
caracleres que I’on doit respecter, comme les noms du Ciel, de la Terre, des
Saints, des Bouddhas, des Ancelres, des Hites el des Preceptes de Tune quelconque
des trois doctrines religieuses ; celui qui, sous ses pas, foule des papiers ecrits,
ou qui les fail servir a des usag.-s profanes, outrage par cela meme les 6lres
sacres, ou simplement respectables qui y sont mentionnes. Le plus coupable
d’entre vous est le Maitre d’ecole, car ses mauvaises habitudes ont ete certai-
nemenl suivies par ses eleves, et il sera rendu responsable des crimes qu’ils ont
commis par sa faute, el des iiiauvais exemples qu’ils ont propages aulour
d eux. Qu’ils descendent tous dans I''enfer A Ti ».

Le Juge dit alors au roi des Eiifers ; « iNous n’avons plus personne a juger. »

Le Roi se leva et, s’adressant au Lettre qui avail assiste a ce long defile de
coupables, et avail entendu tuiues les sentences ; « Va, lui-dit il, retourne sur
la terre et raconte ce que tu as vu et ce que tu as entendu ici ». Le Lettre lui
repondit: « Mon esprit n’esl pas assez vaste pour se souvenir de lout ce qu’il
a vu el entendu ». — Prends cette pilule, dit le Juge, et quand tu voudras le
souvenir, tulaplaceras seulement dans ta bouche, sans I’avalerj). Le Lettre
remercia et dit encore; « Je vais done relourner sur la terre; je jure de
consacrer ma vie entiere au perfeclionnement de mon elre, alin de devenir un
homme saint ; quels sont les principaux preceptes que je dois observer » ? Le
Hoi lui repondit; « Que tu sois religieux ou laique, souviens-toi que tousles
preceptes peuvent se resumer dans ces cinq vertus primordiales, qui reglent les
rapports entre les dilferentes classes de la societe, e’est-a-dire ; les relations de
sujet a prince, de fils a pere, de frere cadet a frere aine, de femme a epoux et
des amis entre eux. Les peoples doivent au Hoi obeissance, respect et liddile;
ils lui payenl I’impot ; le Hoi doit a ses sujets la protection el lasecuriie, Le fils', 'ocr', 'review', false),
(265, '228', 'https://archive.org/download/lerituelfunerair00dumo/page/n265.jpg', '228

REVUE INDO-CHINOISE

doit cherir ses parents et leur obeir ; et quand ils sont vieux on faibles, il doit les
proteger ct les nourrir. Les parents doivent nourrir leurs enfants etles ins-
truire. Les amis se doivent reciproquement aide et protection, deference et
sincerite. L’epoux doit proteger I’epouse ; celle-ci doit obeissance a I’epoux. Le
frere cadet doit respect et obeissance a son aind, et celui-ci doit proteger son
frere cadet. Tons les enseignements se rapportent a ces devoirs sociaux ».
Le Lettre remercia, et il se trouva soudain transporte dans sa demeure ;
son ame avait de nouveau anime son cadavre^ et sa famille le voyait avec
slupeur se lever et reprendre sa vie ordinaire, alors qu’elle se disposait a I’en-
sevelir. An bout de qnelques jours, il se mil an travail, et il ecrivit le recit
qu’on vient de lire.

Des graces speciales sont attachees a la lecture de ce Livre ; celui qui le pro-
page par I’impression peut obtenir les plus grandes faveurs. Ceux qui veulent
obtenir des biens, gueiir d’une maladie, reussir aux examens, preserver leur
maison de I’incendie, etc., etc., n’ont qu’a faire graver les planches de ce
Livre et a en distribuer gratuilement un certain nombre d’exeiuplaires. Un
homme de Tien du-o-ng, nomme Uang-nguyen, en fit ainsi imprimer dix mille
exemplaires a ses frais ; un autre, nomme Tru’O’ng-tu''-Anh, en fit imprimer
et distribuer trois cents exemplaires pour sauver la vie de son enfant, malade de
la variole.

L’enfantillage, le burlesque et I’horrible furent, de tous les temps et dans toules
les religions; on les employa pour frapper les intelligences pen evoluees et leur
imposer, par la crainte, des verites que de simples developpements pbilosophiques
auraient ete impuissants a leur faire admetlre. Si le lecleur a bien voulu ecarter
ce qui, dans les rites populaires que nous avons decrits, est simplement acces-
soire et mise en scene, il a pu reconnaitre qu’une pensee tres pure etcon-
solante s’en degage : la continuation de la vie apres la mort, I’imperissabilite du
moi. G’est la pensee spiritualiste ; elle fut et elle est restee la pierre fondamentale
des grandes Religions ; a elle se rattache la conception des recompenses et
des peines, la sanction morale apres la mort, des actes de la vie terrestre.
L’ensemble des pratiques superstitieuses, que nous avons passees en revue,
constitue la doctrine exoterique de la Religion des Annamites, variable et
extensible selon ledegre d’intelligencedechacun. Mais le Philosophe, icicomme
ailleurs, sait en degager la formule esoterique ; nous n''en voulons pour preuve
que la maxime qui termine ce meme livre de I’Enfer, dont nous avons donne
I’interpretation, et oii la consequence des cRuvres dans la transmigration est
presentee sous des couleurs si humainement terribles :', 'ocr', 'review', false),
(266, '229', 'https://archive.org/download/lerituelfunerair00dumo/page/n266.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

229

LA CONSCIENCE

L’enfer n’existe pas ailleurs

QUE DANS LA CONSCIENCE IIUMAINE.

CeLUI DONT la CONSCIENCE
EST SANS REMORDS,

OU DONC POURRAIT-IL TROUVER
UN ENFER?

Et pour terminer cel ouvrage, nous reprendrons la phrase de M. Eugene
Melchior de Vogue ; « Uunivers est le foyer d’un vasle travail d''epuralion ou
Videe religiense^ ime sous des vetements dissemhlables, va loujours s^elevant,
s''illumivanl a mesure quelle atteinl des races superieures (1) ».

(1) Voir page 6 ; Avant-propos.', 'ocr', 'review', false),
(267, '230', 'https://archive.org/download/lerituelfunerair00dumo/page/n267.jpg', '230

REVUE INDO-CHINOISE

I

^ ^ ft

ft

Fi^. 1 Hi — r(ii -siTnil(‘ tie la nm nne
•fin tf^rnime le l.ivrc annniiiilc (It''S I ci/ics dc I''t^nfer.', 'ocr', 'review', false),
(268, '231', 'https://archive.org/download/lerituelfunerair00dumo/page/n268.jpg', 'APPENDICE', 'ocr', 'review', false),
(269, '232', 'https://archive.org/download/lerituelfunerair00dumo/page/n269.jpg', '.V. ; ■s''\ ,"-v-''''.'' >''''v ^iL’J

■■-■•••• ■ < ^ .■ ■ ''^.■'' ''■ ''''-V'' .

: ''''V ''? •''.jjl'' .i ^. ■

'' ; “//--‘:;-c'' -V;-, c^j^'' i^r'' 1

. ■ • ;■ .V ,■ V ,, ,'' ''

, • ’‘i '' ''■''■•'' ‘t''"''-: ".- V'''' -'' '' -i- ^S''''

• "»''..■ . - /. i'' '' • : '' .''''.v»''’ ^ ■ ''a . . ''> •^''.■-•''/Vv.^-''.Vi •/." .» . ''2

■''■»■•••’ •''■ •-;''*••♦ -i. i.:-..v

■•, . ■■,■• ■■>.■ . V -, - ■ij>>:-,''- ..:-i ,■

-■ z , ,v.''', 'ocr', 'review', false),
(270, '233', 'https://archive.org/download/lerituelfunerair00dumo/page/n270.jpg', 'APPEND! CIi

Les biens dits : Ha''O’NG-HOA ^ >X. OM de I''encem et du feu, dont le reveuu esl affecte,
dans les families aisees, a I’entrelien du culte des ancetres (1 ).

Les mots : hmyng-hua, oo plutol les caracteres lunrug-hoa representeiit les purfums etie feu
qui bruient surl’autel de la i''ainille eii I’honneur des ancetres.

Dans ce pays, on appelle hu-o-ng-hoa la portion du patrimoine, destinee a subvenir an culte
des ancetres et a I’entretien des tombeaux.

Le pauvre a des enfants pour etre honore par eux pendant cette vie et apres sa niort. 11
compte, pour cela, sur I’education tradilionnelle qu’il a donnee a ses enfants, et sur la piete
filiale religieuse qu’il a su leur inculquer.

Le riche s’efforce d’assurer ce meme resultat, en dediant une portion de ses biens a cel
usage. Le bien ainsi dedie au culte est inalienable et se transmet, de male en male, par ordre de
primogeniture. La Loi veille, de tout son pouvoir, a ce que ce bien soit conserve et ne soit pas
detourne de son usage. •

11 ne faudrait pas croire (jue le revenu des biens dedies aux ancetres soit tout absorbe par le
culte, comme nos fondations perpetuelles de messes dans les families catholiques. iNon, le bien
dedie au culte sert au culte des ancetres, mais il sert aussi a rnaintenir celui qui est charge du
culte de la famille dans une situation convenable qui assure I’observation des rites.

Quand le pere meurt intestat, ses heritiers, s’ils se respectent, consacrent une part au
hu-o-ng-hoa.

Quand il ne meurt pas instestat, il designe lui-meme une portion de ses biens pour cet
usage. Rien ne limite I’importance des biens de hu-o-ng-hoa qu’il constitue, etlaloi oblige les
descendants a se conformer a sa volonte.

Vous comprendrez done, que celui qui n’a pas de posterite doive chercher a s’en creer une-
Aussi, la loi regie I’adoption et ordonne de susciter, au parent mort sans posterite, une des-
cendance choisie parmi les proches ayantmemes noms et. memes ancetres. Elle exige, en outre,
que dans ce choix on suive la loi de I’age. Si I’adopte est etranger a la famille, ce qui arrive
quelquefois, il sera inapte a continuer la posterite et a rendre le culte ; bien qu’il doive,
d’apres la loi, etre traite comme un enfant legitime en ce qui concerne I’heritage de
I’adoptant.

La piete ne consistant pas, dans une famille, a avoir une masse de biens voues au culte,
ces biens n’etant pas voues specialement a telle ou telle personne, mais pouvant servir au culte
de tous les ascendants au fur et a mesure qu’il s’en forme, on n’est pas oblige, dans les families,
d’augmenter a ebaque generation la part hu-o-ng-hoa.

La part du culte n’a, dans la prali(|ue, aucune mauvaise inlluence sur la distribution des
richesses. Grace aux moeurs du peuple, a son peu de superstition, elle ne croit pas indeli-
niment; lorsqu’il y a peu d’iiiteresses a sa conservation, ou (|ue la famille est ruinee, elle
disparait faci lenient par la negligence ou I’accord des ayants droit.

(1) Nous extriiyoiis ue ([ui suit, relativement aux biens ilii culte des aiiciHres, dos locuns aulo^u’aphiees du Oours
d''Ad ministration annainite du regrette Luro, qui sont aujourd’tmi des docunicuts presque iutrouvahles (G. D.).', 'ocr', 'review', false),
(271, '234', 'https://archive.org/download/lerituelfunerair00dumo/page/n271.jpg', '•2,34

REVUE INDO-CHINOISE

En justice nous ne pouvons, sans tyrannie, porter atteinte a ce droit de dedier une partie du
patriiiioine au cultedes morts et, en bonne pratique administrative, nous devons le maintenir
|oyalement,comme I''ordonne le Code, sans toniber dans I’excesde substituer dans les poursuites
I’initiative dujuge, de I’administration, a celle des mteresses.

C’est ainsi qu’agissait I’Administration annamite, fort peu curieuse de ce qui se passait dans
leur sein. Elleleur laissait le soin de defendre leurs droits et leurs rites, et Je cboix d’appeler
les tribunaux a leur secours.

Les biens vouesau culte sonl designes par les caracteres Iw sang jjjji (1) biensdu culte;
hr dien ijjg {g, rizieres du culte; ou encore par les expressions p/idn hirong-hoa ^ ^
part de I’encens et du feu, plidn tuyet hr ^ part des morts sans posterite.

Nous avons dit que les biens voues au culte, malgre le caractere d’inalienabilite dont les a
li appes le legislateur, linissent par disparaitre dans la pratique pour diverses causes. En outre
il ne s’en cree pas necessairement de nouveaux a cba(|ue generation. D’abord, les personnes
peu aisees, (|ui n''ont pas de hiro-ng hoa venant de leurs ancetres, n’en creent pas toujoursdans
leur testament. Leurs beritiers, en presence d’une succession minime, ne font la plupart du
temps pas de part pour le culte de I’ancetre mort intestat, si personne n’en exige I’erection
parmi les coberitiers. Enlin, dans les families oil le hic-ong-hoa a une etendue considerable, on
n’y ajoute rien ou presque rien dans les partages subsequents.

Souvent, par la ruine de la famille, il ne reste de sacre que I’etroit espace oii sonl les tom-
beaux ; espace Ires facile a reconnaitre par ses tumuli. La loi le couvre de sa protection et de-
fend de vendee le terrain des tombeaux. Aussi, dans lacoutume, on a toujours soin d’excepter
par une clause speciale, ce terrain, de la vente du reste du champ. Or, la famille pauvre, no
lardant pas a se disperser, les tombeaux disparaissent a leur tour peu a peu. Oh! le nouveau
proprietaire ne les delruit pas; c’est une profanation ijue personne n’oserait co.-nmettre, tant
est grande la terreur des morts. Mais la famille n’existant plus pour les enlretenir, le nouveau
proprietaire les laisse disparaitre sous Taction du temps, le grand niveleur des choses de ce
monde. Ce qui aide puissamment le hirong-hou a disparaitre, c’est : la Loi qui ne prononce
de condamnation, centre le vendeur du hiro-ng-hou, qu’autantque le plaignant prouve par pieces
autlientiques la qualite du bien vendu ; ''2° la jurisprudence, qui ne laisse Tinitiative de la pour-
suite qu’a la famille, jamais au juge.

Le hu-ong hoa n’est qu’un usufruit aux mains de celui qui le possede ; la nu-propriete appar-
tient ala famille. L’un quelconque de ses membres a done le droit de veiller a sa conserva-
tion, de s’opposer a son alienation, ou d’en poursuivre la revendication au nom de la famille.
Quand il y a extinction d’heritier male direct dans Tordre de primogeniture, c’est encore a
la famille qu’il appartient d’en regler la devolution, en se conformant a la loi de Cage. Le pere
ne pent enlever le droit de jouir du hiro-ng-hod a son pi’emier ne, malgre la liberte de tester,
parce que le hiro-ug hoa n’est pas sa propriete, parce (fue c’est la loi et non la volonte du pere
qui fait Aodich-tn- herilier du hirong-hoa.

Les condamnations graves, qui mettent celui a qui revient le turong-lioa dans Timpossi-
bilite derendre le culte aux ancetres, ont pour resultat de frapper d’incapacite le beneficiaire
condamne; ce qui Tempeche de jouir du hiro ng-hod, et fait passer ce bien en d’autres mains
jusriu’a ce qu’il ait epuise sa peine. Les fautes centre la piete filiale frappent d’indignite le
benificiaire du htrong-hoa. La famille a le droit d’exclure Tindigne et de cboisir un autre
membre pour jouir de ce bien.

Les filles sent inqrropres a rendre le culte. Hone, taut qu’il exisle, dans une branclie quelcon-
(jue de la famille, des males ayant memes noms et memes ancetres que celui ou ceux en faveur
desquels le /«(co7/g''-/roa est erige, les lilies n’en peuvent beriter, Mais, en Tabsence de males.

(1) .Xu Tonkin, on dil lii son. (G. li.J', 'ocr', 'review', false),
(272, '235', 'https://archive.org/download/lerituelfunerair00dumo/page/n272.jpg', 'RITUEL FUNBRAIRE DBS ANNAMITES

235

les lilies peuvent jouir du hii-o-ng-hoa M lent'' pere et se le partager ; c’est id la dernid’e pe-
riode de I’existence de ce bien inalienable.

Les raisons en sont nombreuses : les enfaiits des lilies ii’onl plus mrnie noni et ineines ance-
tres (jue ces lilies ; ces filles elles-menies ont perdu leur nom en se niariant ; enfln, ne se se-
raient-elles pas mariees, que le htco-ng-hoa s’eteint a elles parce qu’elles sont femmes ne pou*
vant faire les sacrifices. Entre leurs mains le hico-ng-hou redevient un bien ordinaire ; pro-
priete de toutes les coberitieres, pouvant etre vendu, partage.

On peut se demander si, apres le deces du dernier male, ce sont les lilies vivantes ou I’ainee
des lilies qui beritent seules ? Nous repondrons que le hu-o-ng-hoa s’est eteint en passant au\
femmes; il n’est plus qu’un bien commun des descendantes du dernier male, comme plus pro-
clies beritieres. Par consequent, les lilies vivantes en prennentleur part, et les enfants des lilies
mortes viennent an partage par representation de leur mere.

Hans la coutume, les femmes rendent quelquefois le culte aux ancetres ; cela arrive dans les
families on les males out disparu ou sont tombes dans la pauvrete. Alors les femmes, si elles
sont mariees a des persoiines aisees, voyant qu’il no reste personne, pour rendre le culte a la
memoire de leurs pere et mere, et [lOur s’occupu’ des tombeaux de leur ancienne famille, reri-
dent elles-memes le culte et enlretiennent les tombeaux. Mais elles ne font que les ollrandes aux
ancetres; elles ne peuvent accomplir les autres ceremonies riluelles a cause de leur sexe.
Souvent, dans ce cas, elles font venir leur parent pauvre et lui font accomplir les ceremonies,
dans un endroit particulier de la maison de leur mari, mais non dans la salle des ancetres
du mari.

Dans une famille, (juand tous les enfants sont separes, ont leur part propre du patrimoine,
il peut arriver qu’un d’entre eux meurt sans posterite. Alors la famille doit, d’apres la loi, susciter
une famille a celui qui est niort sans enfants.

Done, si dans une famille qui a pour ancetre 1, il y a eu Irois enfants representes par 2, 3,
4 (dans ces pays-ci Paine est toujours appele deuxieme, parce que son pere est le premier
dans la maison), si le 3 est mort sans posterite, il faudra lui en susciter une ; a cet effet,
suivant la loi de Page, on choisira 3’, second fils de Paine; si Paine n’a qu’un fils, on choisira
3”, et a son defaut 4”, enfants de 4. On ne peut pas choisirS’ parce qu’il est occupe pour le
culte de la famille, ni 2” parce qu’il est occupe pour le culte de 4, son pere.

Si 2 et 4 n’ont chacun qu’un fils, alors 2” sera pris de preference a 2’, parce qu’il a moins
d’ancetres a lionorer.

Si 3 et4 n’ont pas d’enfants et que 2 n’en ait qu’un, 2’, il faudra cherclier dans les enfants
des autres brmches de la famille, qui auront des enfants au nieme degre de PaieuI commun
que le serait le fils du mort sans posterite, s’il en avait eu une. .\insi, dans le cas actuel, 3
et 4 n’ayant pas d’enfants, 2 n’en ayant qu’un seul, on ira cbercber III’, fils d’une autre
branche pour faire la posterite de 3 et 4.

S’il n’existe pas de brandies, que 3 et 4 morts sans posterite, il n’y ait que 2'', celui-ci ne
pourra etre cboisi pour continuer la posterite ni ses enfants non plus. Ses enfants ne peuvent
dre choisis dans aucun cas, puisqu’ils seraient, par rapport a Paiicetre commun, inferieurs
(Pun degre aux enfants de 3 et 4. Dans ce cas, quand il ne peut iHre suscite de posterite ii 3
et 4, 2’ aura forceraent leur beritage, il en sera proprietaire, mais il devra coiisacrer une
portion du bien de 3 et une portion du bien de 4, sous le nom de part tnyet-tw pour les join-
dre au hiro-ng-hoa, afin d’assurer dans les generations subsequentes le culte des morts sans
posterite. En outre, d’apres la coutume, un piu''e de famille ricbe qui a des frd''es ou soeurs
mods pauvres, sans posterite, leur fait souvent, sur ses propres biens, une part tuyel-tu-
il ajouter au liu-o-ng-hoa, pour que la memoire de ceiix qui n’ont pas eu de posterite ne soit
pas perdue. Il faut, naturellement, pour eriger ce tuyel-tic, une disposition testamentaire
expresse.', 'ocr', 'review', false),
(273, '236', 'https://archive.org/download/lerituelfunerair00dumo/page/n273.jpg', '536

REVUE INDO-CHINOISE

l.a famille, dans la succession normale des generations, a pour chef de la parente le chef
de la branche ainee puisqu’il est, d’apres I’ordre de la nature, I’aine d’age.

Mais vous savez que la mort ne repartit pas egalement ses coups sur toutes les generations;
on concoit des lors que la branche ainee puisse etre representee par un mineur. Le chef de
la famille sera alors, suivant la loi de I''age, le chef de la branche collaterale la plus proche.

En d’autres termes, c’est toujours le plus age des parents des diverses branches qui est le
chef de la famille: trichig fpc

I.e chef de la famille veille a ce (jue celui a qui est devolu le hwo-ng-koa, qui est designe
sous le nom de fru''on</ naw ^ accomplisse les riles et ceremonies. Si celui-ci vient a
mourir et qu’il laisse des enfants mineurs, le chef de la famille, s’il est un des freres cadets
de celui qui avail le hu-o-ng hoa, pourra le remplacer dans les sacrifices ; mais s’il est son
oncle, s’il est plus age que celui qui ale hu-o-ng hoa, il ne pourra pas offrir les sacrilices a sa
place, parce ijue I’on ne pent offrir les sacrifices pour ceus qui sont au-dessous de soi d’apres
la loi de I’age. 11 devra, dans ce cas, choisir quelqu’un d’un age convenable, pour remplir les
obligations a la place du cUch-ton mineur, en ce qui concerne les sacrifices au pere de ces
mineurs; mais il offrira lui-merne le sacrifice pour les ancetres places au-dessus de lui.

A la majorite de I’heritier du hti-o-ng-hoa, determinee par le manage de celui-ci, le chef de
la famille lui remet le hiro-ng-hoa et le soin de faire les sacrifices. Si le dich-ton n’est pas
encore marie, mais qu’il ait atteint sa vingtieme annee,. il sera egalement considere comme
majeur et le hiro-ng hoa lui sera encore remis. A partir de ce moment-la, le chef cesse d’offrir
des sacrifices, mais il reste toujours le chef de la famille.

Dans la pratique, la famille ne s’etend pas infiniment ; elle se compose de tons ceux qui
doivent porter le deiiil d’apres la loi, et des personiies ayant meme nom et memes ancetres,
alors meme qu’elles seraient parentes eloignees. La famille ne s’entend que de la descendance
masculine. Tons ceux qui sont allies de la famille en sont exceptes; ils sont ngogi ho,

Les enfants des femmes de la famille ne viennent pas aux heritages par representation de leur
mere, a moins que ce ne soil pour la part partrimoniale de celle-ci. La famille se borne
toujours aux personnes ayant memes ancetres.

Par consequent, la mere apporte ses biens dans la famille de son mari. Si elle meurt la
premiere, elle a pour heritiers ses descendants ou son mari. Si elle est veuve, elle peul, en
observant le veuvage, rester usufruitiere des biens de son mari. A sa mort, les biens des
epoux retournent generalement a un neveu du mari, soil parce qu’elle a eu soin de susciter
line posterite a son mari en adoptant un de ses neveux, soil parce que la famille du mari aura
choisi quelqu’un pour susciter une posterite aux deux epoux.

S’il n’est pas possible de susciter une posterite a ces deux epoux, alors leurs biens revien-
dront a I’aine de la famille, et une part de ces biens sera erigee en tuyet-tw destine au culte
de leur memoire.

.lusqu’ici nous avons raisonne dans I’hypolhese d une seule mere de famille, mais il peut y
avoir plusieurs meres.

D’abord un mari veuf, qui n''avait (ju’une femme auparavant, peut se remarier. Dans ce cas-
la, il a eu success! vement deux femmes legitimes. La premiere s’appelle dich-mdu
les autres femmes legitimes epousees, par cause de mort successive, seront designees par la
loi sous le nom de appellation plus respectueuse que notre appellation de

maratre, vulgairement traduite par me-ghe.

Si, apres avoir pris sa deuxieme epouse legitime, le mari meurt, cesera la ke-mdu qui adminis-
trera les biens des enfants des deux lits ; de sorte que si elle-ci veut s’opposer au partage, d’apres
la loi qui defend de partager du vivant des peres et meres, les enfants ne pourront forcer au
partage, car les kc-mdu est, d’apres la loi, la mere des enfants des deux lits, et tous les enfants
doivent, a sa mort, porter le deuil comme si elle etait leur vraie mere. Quant au hwo-ng-hoa', 'ocr', 'review', false),
(274, '237', 'https://archive.org/download/lerituelfunerair00dumo/page/n274.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

237

s’il y en a un, la le-mdu sera toujours obligee de le remettre a I’aine des enfants, au dich-hc
on dich-ton ^ s’il est en age; ce sera nu chet''de la famille a veiller a cela.

Luro. Cotirs d'' Administration annarnite (lei;ons autographiees).

DISPOSITIONS DU rODE ANNAMITE RELATIVES AUX VETEMENTS DE DEUIL, A LA DUREE DU DEUIL,

AUX INHUMATIONS, AUX VIOLATIONS DE SEPULTURES, ET AUX PERSONNES EN DEUIL COUPABLES

DU DELIT DE FORNICATION (1).

11 y a cinq vetements : I''origine de ces cinq distinctions est dans la difference de proximite on
d’eloignement, des cinq generations qui reglent les differences de degres et de duree en annees
et en mois. Bien que ces dui ees augnientent ou diininuent avec rimportance on la legerete
du bienfait reiju, cependaiit, toutes sont basees sur la raison naturelle. Le Tien ky (2) dit :
« Quant ledeuil dure deux fois juqu''al’anniversaire de I''evenenient, il est dit de trois ans; Quand
ledeuil durejusqu’a I’anniversaire de I’evenement, il est dit de deux ans. Le deuil de neuf mois
dure trois saisons ; celui de cinq mois dure deux saisons; celui de trois mois une saison ». Le
rite est ne de sentiments naturels au cceur dei’bomme; c’est pourquoi il iie peut cesser
d’exister.

Le deuil a quatre degres appeles ; « veritable vetement, vetement d ■ devoir, vetement au-
gmeiite et vetement diminue ».

Le veritable vetement ; est celui qui doit elie porle, taut a cause des sentiments naturels
qu’a cause du rang de la personne decedee dans la famille ; par example : c''est le vetement
coupe que les enfants doivent porter, pour le deuil de leur pere ou de leur mere.

Le vetement de devoir ; est le vetement porte par devoir par des parents qui, bien qu’elran-
gers par la naissance, ont cependant un rang egal dans la famille ; par example; c’est le vete-
ment coupe porte par une bru, pour le deuil du pere ou de la mere de soa epoux.

Le vetement auymente ; c’est le vetement qui, nalurellement, ne devrait etre porte, el qui
Lest cependant parce que le rite I’exige ; dans ce cas, on suit une regie plus grave pour un
deuil plus leger ; p.ir exemple ; c’est le vetement coupe que pi.rtent les petits-lils de droite li-
gnee, pour leur aieul ou leur aieule.

Le vetement diminue; c’est le vetement porte quand, bien que les sentiments d’affection ne
soient pas moindres, le rang de la personne dans la famille est cependant diminue ; et, alors,
pour un deuil plus important, on porte le vetement d’un deuil moins grave ; par exemple; c’est
le vetement diminue que les lilies, deja sorties de la famille par leur manage, portent pour
leur pere ou pour leur mere.

Kobe coupee; trois ans.

Dans le vetement de deuil, la partie d’enbaut est appelee Ihoi et celle d’en bas thu-o-ng (3);
on donne par extension, aa mot thoi, le sens du mot toi, incline, abattu (4).

■Joupe, c’est-a-dire ; pas ourle.

Ce vetement est fait de I’etolfe de clianvre ecru laplus grossiere ; les bords de I’habit, sur les
cotes, et le bord inferieur ne sont pasourles. Le bord superieurdu vetement est cousu a I’en-
vers, la couture en dehors ; sur le dos il y a une piece appelee ; piece du fardeau, pom''

QI Extraits du Code annarnite (traduction Pliilastre).

(2) Titre d’un chapitre du Livre des Rites.

(3) Le premier est une robe longue a manche.s, qui sera decrite im peu plus loin ; le second, une espece de jupe qui
descend encore plus basque la robe, a peu pres comme dansle vetementactuel de ceremonie des Fonctionnaires chinois,
et absolumentcomme dans le costume actuel de ceremonie des Fonctiounairesannamites.

(4) Le mot tiwi, nom du vetement, n’avait primitivement pas ce dernier sens ; on le lui a attribue parce qu''il a a peu
pres le meme son que le mot Jdi, et pour exprimer que ce vetement indique I’abattemeiit cause par la douleur; on
verra plus loin un cas tout a fait semblabic sur le mot loiiQ^ ensemble.', 'ocr', 'review', false),
(275, '238', 'https://archive.org/download/lerituelfunerair00dumo/page/n275.jpg', 'REVUK INDO-CHINOISE

•^38

indi()uer (lue la personne en deuil porte le I''ardeau de sa douleiiret de ses regrets; celte |ii^ce
est faite d’etofl’e ; elle est carree et niesure sept ponces de cote ; elle est rattachee par une cou-
ture au l)as du collet, et est {)endaute. i

Devant, a I’endroit du cnnir, il y a une piece appelee, comme le vetement, thoi, pour luon-
Irer que les enfanls pieux ont le coeur del''aillant (du mot toi), sous le poids du chagrin. On
emploie pour la faire un niorceau d’etoffe long de six pouces et large de quatre ; elle est cousue
sur le cote gauche du devant du vetement. A droite et a gauche, le vetement a un collet exte-
rieur ( I ) ; sous les deux aisselles, il y a deux pieces pendantes vers le has, et en forme de queue
d''hirondelle, pour recouvrir les hords du vetement de dessous appele thico-ng. — Devant le
Ihucrng ou vetement de dessous, il y a trois plis; derriere, il y a quatre plis; les coutures en
dedans et le pli de I’etolTe en dehors. Les plis de devant nefont pas suite aux plis de derriere 1
ces plis font trois ruches ; le mot ruche veut dire qu’on ploie les deux cotes pour les ramener
vis a vis Tun de I’autre, oil il sont cousus, ce qui forme un vide a I’interieur. — [.a matiere
de la coiffure est le papier code; cette coiffure est assez longue pour depasser I’occiput et elle
a trois petites ruches, toutes tournees vers la droite, qui, en realite, fornient trois plis. On
emploie une corde, qui passe depuis le haut du front et se lie derriere la nuque, ou elle secroise
etrevient vers le devant, de chaque cdte,jusqu’a I’oreille o(i elle est attachee de fafon a former
un arret; la corde qui reste au-dessous de cet arret pend vers le has, formant deux brides qui
sont nouees sous le menton. — Pour tour de reins, on emploie une corde formee de deux bring
reunis et tordus ensemble, dont les deux bouts sont lies, effiloches et pendants. A I’endroit oil
les deux bouts sont noues, et de chaque cole, on les attache avec une corde plus fine. — Les
chaussures qu’on met aux pieds sont faites d’une certaine herbe a tige creuse. — Pour baton
de pleurs », s’il s’agit du deuil du pere, on emploie un bambou dont on prend les nceuds exte-
I’ieurs comme emblemes; le pere est le ciel du Ills {i), le bambou est rood comme le Ciel; le
bambou ne change pas pendant les quatre saisons de I’annee, la douleur du fils qui pleure son
pere doit, de merne, traverser le froid et le chaud sans en etre influencee. Pour le deuil de la
mere, on emploie le bois de I’arbre appele dong (3) ; on donne par extension au mot dong,
noni de I’arbre, le sens du mot dong, ensemble; c’est-a-dire que le coeur du fils met la mere
au meme rang que le pere. A I’exterieur de ce bois, il n’y a pas de nceuds ; les nceuds sont a
I’interieur, on les considere comme emblemes indiquant Iq conservation. La moitie superieure
(111 baton est taillee ronde, selon la forme du Ciel; la moitie inferieure est taillee carree, selon
la forme de laTene. Pource bois comme pourle bambou, indilfereinment, la souche ou racine
doit etre en bas. La longueur doit etre telle qu’il arrive a la hauteur du coeur; les pleurs d’un
fils pieux n’ont pas de nombre, son corps en est malade ; le baton est I’aide des malades ; la
inaladie lui vient du coeur, c’est pourquoi la longueur du baton est determinee par la hauteur
du coeur:

Robe courte, periode complete avec baton ;

Robe ourlee, periode complete sans baton ;

Robe curlee, deuil de cinq mois ;

Robe ourlee, deuil de trois mois.

Le nom de ce vetement est te thoi ; U veut dire qu’il e.st consu et ourli’''. On emploie, pour
le confectionner, une etoflfe de chanvre ecru d’un degre superieur a la plus grossiere et on ourle
les cotes et le bord inferieur; le reste est comme pour la robe coupee. — Les anvts et les
brides du chapeau sont fails avec de I’etolfe. — Le baton est fail de hois de ihuig ; si le deuil

,1) Dont le cole g''auclie p isse ea cioisant sur le boat de droile el vient s''allaclier ii la handle droilc.

(2) Le riealcur.

(3> Erythrine, arbre coiiimun(;ment, et a toil, appele Flamboyant en Cochinclune [Note du Traducteur),', 'ocr', 'review', false),
(276, '239', 'https://archive.org/download/lerituelfunerair00dumo/page/n276.jpg', 'RITUEL FUNKRAIRB DES ANNAMITES

^39

ne comporte pas le baton, on ne I’emploie pas. — [.es chaussures sontfaites d’nne berbe appe-
lee so, on de clianvre. — Selon les anciens rites, pour le deuil de la mere, le vetement etait
porte trois ans ; mais, le veiement exterieur appele thoi etait ourle parce que Ton n’osait pas
mettre la mere an meme rang que le pere ; acluellement la regie est que, pour la mere com-
me pour le pere, indifferemment, on porte le veiement coupe, tandis que le veiement ourle est
celui qu’on porte pour le deuil qui dure une annee. Mais ce vetement ne se porte pas seulemenl
pour le deuil de la periode d’une annee; la robe ourlee se porte aussi pendant cinq mois et
pendant trois mois. I.es aieuls, les bisaieuls et les trisaieuls paternels viennent immediatemen
apres le pere comme importance dans la famille ; ils sont dans une position tcute differente de
celle des autres parents et voila pourquoi le nombrede mois, pendant lequel est porte ce vete-
ment, est diminue, tandis que la regie relative au vetement n’est pas modifiee ; on n’ose pas
porter, pour des parents aussi preeminents, le vetement de deuil qu’on porte pour des parents
d’un rang inferieur.

C.ROS OUVRAGE, NEUF MOIS.

Gros ouvrage : le nom de ce vetement vient de ce qu’il est fait d’un ouvrage grassier ; ce
vetement est porte neuf mois, ce (pii est la duree extreme de toiite chose (1 ).

OUVRAGE FIN, CINQ MOIS.

Ouvrage lin : ce nom du vetement vient de ce qu’il est fait d’une etoffe dont le tissage e.st
fin ; c’est un vetement d’un degre au-dessous de celui appele groS ouvrage ; il se porte cinq
mois, parce que c’est la duree de I’inlluence du principe dirmig (2).

GHANVRE SOYEUx"; TROIS MOIS.

Le nom « clianvre soyeux » vient de ce que le lil, employe pour faii’e le tissu, est aminci
et rendu lin comme nn lil de soie. Dans I’antiquite, le mot ti''r (traduit par « soyeux ») etait in-
distinclement employe pour le mot ttr, lil de soie. Le vetement est fail de I’etolfe cuite et blan-
chie la plus fine et ressemblant a un tissu de soie. C’est le plus leger des vetements de deuil.
II se porte trois mois parce que c’est la duree d’une saison.

COIFFURE DE DEUIL (3)

Ceci est le complement des cinq vetements de deuil ; il indique un deuil encore moins rigide
que le vetement de clianvre soyeux. La regie est, qu’il se fait d’un niorceau d’etolTe large d’un
pouce, partant de la nuque et revenant croiser sur le front, retournant en arriere et s’en-
roulant autour du chignon. Pour les parents eloignes des cinq general ons, le vetement de
deuil est le vetement de clianvre soyeux ; la s’arrete le port du vetement de deuil ; en dehors
de ce dernier cas de deuil et dans tous les autres ca , onne porte plus que la coiffure de deuil.

Si on vient a se trouver en deuil, ou a assiter a un enterrement, on doit revetir des habits
non teinls et s’envelopper la tete d’une piece d’etofie blanche. Cette etoffe, seule, entourant la
lete, ne constitue pas un vetement completde deuil.

(1) Cela se rapporle a la duree de la vegetation de toiites les plantes qui croisscnt, lleurissent et perdcnt leurs feuilles
en trois saisons.

t2) Principe du bien, de la lumiere, de la chaleur, principe male, etc , etc.
f3) Litteraleiiient : coilTure de deuil sana chapeau, tete nue.', 'ocr', 'review', false),
(277, '240', 'https://archive.org/download/lerituelfunerair00dumo/page/n277.jpg', '240

REVUE INDO-CHINOISE

(LeCode donne ici Ic tableau des cinq veleraents de deuil daiisle cas dit: de a veritable vete-
nient», pcur les neuf classes de parents de la souche).

A partir de soi-meme et en remontant la ligne ascendante, on donne aux parents le nom
de pere, aieul, bisaieul et trisaieul; de soi-meme et en descendant, on donne aux parents le
nom de fils, petit-lils, arriere-petit-lils et deuxieme arriere-petit-fils. Telles sont les regies
des vetements de deuil pour les neui'' classes des parents de la soucbe. Lorsque la loi emploie
I’expression aieul, les bisaieuls et les trisaieuls sont compris dans la disposition ; lorsqu’elle
emploie I’expression « petits-fils », les arriere-petits-fils et les deuxiemes arriere-petits-fils sont
compels dans la disposition : les regies de gra luation des peines sont les memes pour les tri-
saieuls et les bisaieuls, arriere-petits-fils et deuxiemes arriere-petits-fds que pour les aieuls et
les petits-fils, sans suivre les regies relatives aux vetements de deuil. Toutes les fois que la loi
n’enonce pas formellement les mots aieul et aieule, et qu’elle emploie I’expression generale de
parents preeminents ou plus ages dont le deuil se porte une periode complete, les bisaieuls
et les trisaieuls sont encore compris duns la disposition (art. 37).

Explicatinns coordonnees. — I.orsque les petits-fils de droite lignee sont devenus les parents
« les plus importants » de leur aieul, si I''aine des petits-fils de droite lignee fait defaut, e’est
le petits-fils de droite lignee, suivaut par ordre de primogeniture, qui le rempl^ce ; ce ne pent
etre un fils aine de commune lignee. Si la posterite naturelle de la branche ainee est eteinte, ce
sera la personne cboisie pour lui etre substituee comme posterite qui deviendra le parent « le
plus important)). Selon les rites, un membre dune branche cadette ne pent devenir le parent
« le plus important ». 11 faui examiner avec la plus grande attention les deux articles relatifs
aux dignites hereditaires des parents des fonctioniiaires (art. iQ), « et a finstitution d’un fils
de droite lignee contrairemeut aux regies (art. 76) ».

Explicatiom coordonndes. — I.e fils qui represente la posterite d''un autre liomme, la lille
sortie de sa I''amille par mariage, en deuil de parents de sa propre souche, portent tons le vete-
ment dimiiiue d’un degre. 11 n’y a que la lille sortie de la famille par mariage, en deuil de ses
aieul, aieule, bisaieul, bi>aieule, trisaieul, trisa''ieule, ainsi que de ses freres aines ou cadets qui
representeni la posterite de leur pere, qui ne porte pas un vetement diminue. » Cependant,
celui qui est devenu posterite d’un autre liomme, celle qui est sortie de la famille par mariage,
dans les cas oil ils sont coupables vis a-vis de parents de la soucbe dont ils sont issus, sont
uges en tenant compte de la diminution du vetement de deuil, ou sont juges sans tenir compte
de cette diminution, selon le cas, et la loi particuliere leur est applicable.

Lorsque des parents de meme souche, en dehors deceux pour qui les cinq vetements de deuil
sont institues, se rendent mutuellement coupables ou se nuisent entre eiix, ils sont consideres
comme parents pour le deuil desquels il n’y a pas obligation de porter un vetement parti-
culier. I’our les parents par alliance, il faut qu’il soit clairement mentionne dans les tableaux
qu’ils ne sont astreints a aucun vetement de deuil; alors seulement on pent leur etendre le
benefice de la diminution (1).

(Le Lode donne ici le tableau des vetements de deuil de I’epouse en deuil de parents de son
epoux).

(1) S’il sont menlionnes dans le tableau comme astreints a un vdtement de deuil, ils ont droit a la dlniiinition de
peine qui correspond a ce vetement (a leur degre de parente; ; s’ilsnesont pas portes a u tableau, ils sent consideres, non
comme parents, mais comme personnes quelconques ; cette derniere regie est extraile d''un decret de la 13" annee de
Kien-Long. Jusqii''ici, les tableaux et les notesdes deux codes sont indentiquement les memes ; mais, arrive a ce point, on
trouve dans le Code chinois trois autres paragraphes qui n’ont pas etd reproduits dans le Code annaniile, et dont il sera
parle dans les observations relatives aux tableaux des vdtements de deuil.', 'ocr', 'review', false),
(278, '241', 'https://archive.org/download/lerituelfunerair00dumo/page/n278.jpg', 'RITUEL FUNBRAIRB DBS ANNAMITFS

241

t ExpliC''itions coordonnees. — L’epouse porte, pour le deuil des parents de I’epoux, le meme

vetement que celui-ci ou un vetement different; lorsqueelle, et les parents de I’epoux, sont
coupables vis-a-vis les uns des autres, elle est, tantot consideree comme I’epoux, sans suivre
'' les regies relatives au vetement de deuil, et tantot, selon les regies relatives au vetement de
V. deuil, sans etre consideree comme le serait I’epoux lui-meme. Quelquefois, enfin, elle n’est pas

{ consideree comme le serait I’epoux ; et, de plus, on ne suit pas, a son egard, la regie du vetement

'' de deuil. Dans chaque cas, on doit suivre la regie speciale relative au fait.

Explications coordonnees. — L’epouse en deuil des tantes ou des sceurs ainees ou cadettes
’» de I’epoux porte, pour toutes, le vetement de deuil appele ouvrage tin ; pour les sceurs ainees ou
cadettes de degre (1), elle porte le vetement appele chanvre soyeux, sans distinguer si elles
sont encore dans la famillle ou deja sorties de la famille par manage. Eneffet, le vetement qu’elle
I porte est deja diminue de beaucoup par rapport a celui de I’epouse; on ne peut le diminuer
f de nouveau.

Explications coordonnixs. — Plus loin, dans les » regies sur les vetements de deuil », au cas
ou il s’ngitde ceux qui doivent porter le vetement ourle pendant laperiode d’un an, avec baton,
on trouve compris I’enfant en deuil de sa mere remariee ou de sa mere repudiee ; il n’est pas

dit que I’epouse du fils soit dans le meme cas; done, elle n’est obligee au port d’aucun vetement

de deuil. Quelques personnes disent que, si la mere s’est mariee, ou a ete divorcee avaiit que
le fils soit miirie, la bru, ou epouse de ce tils, ne porte aucun vetement de deuil, tandis que si
ces fails ont eu lieu, apres que le tils s’est marie, I’epouse de celui-ci porte le meme vetement
de deuil que lui.

Explications coordonnm.—D’apresle Tableau des vetements de deuil pour les parents dela
meme souche que soi-meme, le vetement de deuil porte pour les petites-filles-nieces de degre
f (2) et pour les arriere-petites-filles-nieces (3) qui sont encore dans la famille (4) est le vetement
dit: chanvre soyeux (5) ; et si elles sont sorties de la famille par manage, on ne porte aucun
V vetement de deuil; dans le present Tableau, I’epouse en deuil des petites-filles-nieces de degre

''■j: de I’epoux, et des arriere-petites-filles-nieces de I’epoux, porte, pour toutes, le vetement de

chanvre soyeux. Cela se rapporte au cas ou elles sont encore dans la famille. Aucune note
> n’indique specialement que, si elles sont sorties de la famille par manage, I’epouse n’est tenue
A au port d’aucun vetement de deuil (6).

.1;. Recueil codifiL— Lorsque son epoux est devenu posterite d’un autre homme que sou pere,

I’epouse porte les vetements de deuil, iudiques par ce tableau, pour les parents de la famille
; d’adoption de celui-ci; et pour le deuil des parents de la souclie naturelle de son epoux, elle porte
le « vetement diminue », excepte pour le pere et la mere de qui est ne I’epoux, lesquels font
/ I’objet d’une disposition speciale ; pour lous les autres, elle suit la diminution proportionnelle
de degre, indiquee pour I’epoux lui-meme. De plus, dans la categorie des personnes qui, selon
les regies sur les vetement de deuil, portent le vetement ourle pendant la|periode d’un an, sans
^ baton, figure la nouvelle mere de droite lignee ("7), en deuil de I’aine des fils et de tons les
enfanis ; d’apres ceci et par deduction, dans le present Tableau, pour les enfants et les petits-
enfants, sans distinguer s’ils sont deja ou non sortis de la famille (8i, les regies sur les

(11 En frangais, les cousines germaines.

(2) Les lilies des cousins gerniains.

(3) Les lilies des petils-neveux de I’epoux.

(4) Pas encore niariees.

(.5) C’est-a dire qu''elles sont parentes de cinquienie degre annamite ou ciiinois.

(6) Le Tableau a du etre corrige depuis cette note, car on volt qu’aetuellement 11 porte la mention speciale que. si ces
filles sont inariees, I’epouse ne porte aucun vetement de deuil.

(’7) La nouvelle merede droite lignee, e’est la femme prise comme epouse par I’epoux, apres la mort de sa premiere
epouse.

(S Les filles sortent de la famille par manage; les lilies peuvent en sortir par adoption ou en entrant dans les Ordres
religieus .

Rituid funeraire 1 6', 'ocr', 'review', false),
(279, '242', 'https://archive.org/download/lerituelfunerair00dumo/page/n279.jpg', '242

REVUE INDO-CHINOISE

vetements de deuil sont toules les memes ; et il en est encore de meme pour les epouses des
lils et petits-lils.

iLe Code donne ici le Tableau des vetements de deuil de la concubine, pour les parents du
chef de la famille).

Explications coordonnees. — L’epouse est une egale : c’est-a-dire qu’elle tient le meme
rang que I’epoux ; la concubine est une suivante : c''est-a-dire qu’elle ne se tient qu’a cote de
I’epoux. L’epouse dit: « mon epoux » ; la concubine dit: « le chef de la famille ». La difference
est visible. Pour le deuil de la mere et dupere de I’epoux, le vetementestle meme pour I’epouse
et pour I’epoux ; la concubine porte le « vetement diminue « de la periode d’un an ; ce n’est
pas que sa parente soil plus eloignee, c’est qu’elle est de condition vile. Lorsque la concubine
et I’epoux sont coupables I’un envers I’autre, la concubine est parfois consideree comme
I’epouse, a cause de son appellation etdeson rang dans la famille, et par surcroit de severite;
ou bien elle est autrement consideree, a cause del’liumilite de cette condition et par indulgence.

Becueil complet. — Ce Tableau parle des fils sans parler des filles. Les fils de I’epoux ne
portent pas de vetements de deuil pour la concubine de leurpcre, tandis que la concubine du
pere porte pour eux le vetement de deuil de la periode d’un an, c’est-a-dire comme le p6re et
la mere en deuil de leurs enfants. En effet, la femme depend de trois personnes parmi les-
quelles se trouve son fils; la concubine du pere a le devoir d’etre sous la dependance du fils
du chef de famille. Elle porte pour lui le vetement de deuil de la periode d’un an; ce n’est pas
a cause de la proximile desa condition dans la famille, c’est a cause de I’importance de ce de-
voir. S’il s’agit des filles du chef de la famille, il est impossible d’en dire autant d’elles ; il
semble done que la concubine pent ne porter aucun vetement pour leur deuil. Pour ses pro-
pres enfants, elle porte le vetement de deuil de la periode d’un an ; le veritable pere et la veri-
table mere ont le devoir de porter, pour le deuil de leurs enfants, le vetement de la periode
d un an ; done, pour I e deuil des filles nees d’elle-meme, la concubine doit encore porter le
vetement de deuil de la periode d’un an et, si celles-ci sont sorties de la famille par manage,
le vetement de deuil de la concubine est diminue et est appele « ouvrage (1). »

(Le Code place ici le Tableau des vetements diminues de deuil, de la fille sortie de la famille
par mariage, pour les parents de sa souche).

Explications coordonnies. — D’apres le Tableau des vetements de deuil de I’epouse pour
les parents de I’epoux, pour les tantes de I’epoux, et pour les soeurs ainees et cadettes de
I’epoux, le vetement est toujours celui qui est appele : « ouvrage fin » ; pour les soeurs ainees
et cadettes de degre de I’epoux, c’est le vetement appele « ebanvre soyeux » ; done, pour la fille
sorlie de la famille par mariage, le vetement, lorsrju’elle est en deuil de ses neveux de sa
propre souche, ou en deuil des epouses de ses freres aines ou cadets, devrait etre encore
celui qui est appele : « ouvrage fin » ; et lorsqu’elle est en deuil des epouses de ses freres
aines et cadets de degre, elle devrait, de meme, porter le vetement appele ebanvre soyeux;
acluellement le Tableau n’en dit rien, done c’est que, dans tous les cas, elle ne porte aucun
vetement de deuil ("2).

Recueil codifie. — Le petit neveu (3), pour le deuil de la tante-aieule (4) sortie de la
famille par mariage, porte le vetement de ebanvre soyeux ; I’epouse, pour le deuil des petites
filles-nieces (4), de nieces de degre, et des soeurs ainees et cadettes de degre de I’epoux,

(1) Gelte expre.''ision est expliquee plus bas, dans « les explication coordonnees » qui suivent le Tableau.

(2) Ce qui est dit dans celto note parait un peu subtil et ne lesulte nnllement du Tableau lui-menie. C’est d’autan
nioins admissible que le Tableau pai''le ,''^pccialenient do fils aine et des autres enfants sans distinction dc sexe. Si ret
que dit la note etait vrai, il semble (pto le Tableau ne devrait parler que du fils aine sculeinent.

(1, 2, o, 4) 11 ne fail! pas oublier lavaleui de ces expressions qui signifient ; fils du neveu, grand’ tante, petites-
lilies des neveux, etc., etc. Malgre la difficulte de se familiariser avec ces appellations, il vaut mieux les conserver pour
inieux faire ressortir le caraclere, de la cinstilution de la famille Chez les peuples de race cliinoise.', 'ocr', 'review', false),
(280, '243', 'https://archive.org/download/lerituelfunerair00dumo/page/n280.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

243

toutes sorties de la families par manage, porte le vetement appele: chanvre soyeux. L’epouse,
pour le deuil des propres soeurs ainees et cadettes, ou des propres tantes de I’epoux, sans dis-
tinguer si elles sent encore dans la farnille ou si elles en sont sorties par le manage, porte,
pour toutes, le vetement appel6 ; ouvrage fin ; done, la fille sortie de la familie par manage,
pour le deuil de ses petits-fils-neveux, des epouses de ses oncles-aieuls, des epouses de ses
oncles de degre, des epouses de ses freres aines et cadets de degre, des epouses de ses pro-
pres freres ain6s et cadets, et des epouses des fils de ses propres freres aines et cadets de sa
propre souche, devrait, pour toutes, porter un vetement de deuil. iMais la fille sortie de la
familie par son manage, en deuil des epouses de ses oncles-aieuls, et des epouses de ses oncles
de degre de sa propre souche, est, dans les deux cas, d’apres les aregles sur les vetements de
deuih), rangee parmi les personnes qui portent le vetement appele : chanvre soyeux ; on pent, de
la, conclure par extension pour les autres plus eloignes.

La fille sortie de la familie par manage, en deuil de ceux de ses freres aines ou cadets qui
continuent la posterite de leur pere, porte d’ailleurs le vetement de la periode d’une annee
et non le c vetement diminue)) appele : gros ouvrage. (V''oir la liste des regies sur les vetements
de deuil).

La fille sortie de sa familie par manage, en deuil des parents de sa propre souche, porte
un vetement diminue ; done, les parents de sa propre souche, en deuil de la fille sortie de
la familie par manage, portent egalement un vetement de deuil diminue, comme on le voit
dans divers tableaux. Mais, pour le deuil de la fille ou de la petite-lille sorties de la familie par
manage, aucune annotation n’annonce clairement le vetement diminue, que doivent porter le
pere ou la mere et Taieul ou I’aieule. Dans les regies sur les vetements de deuil, et parmi les
personnes qui portent le vetement appele : gros ouvrage, on trouve le pere et la mere en
deuil de la fille sortie de la familie par manage ; e’est-a-dire, que le vetement de la periode
d’un an est diminue jusqu’a devenir ce qui est appele : ouvrage. II semhle qu’on peut en con-
clure, par deduction, pour les autres cas.

(Le Code place ici le Tableau des vetements de deuil pour les parents de la ligne exterieure).

Explications coordonnies. — Le vetement de deuil pour Taieul et I’aieule en ligne exte-
rieure, ou maternels, est seulementle vetement appele: ouvrage tin; tandis que dans les lois, ces
parents sont consideres comme des parents preeminents ou plus ages, pour le deuil desquels on
porte le vetement de la periode d’un an ; et cela, parce que le hienfait que I’on a repu d’eux
et le devoir envers eux S''^nt egalement grands. Mais il n’en est ainsi que pour le propre peu’e
et la propre mere de la mere; s’il s’agit des pere et mere de la mere de droite lignee, ou de
la nouvelle mere de droite lignee, de la mere, le vetement de deuil (jni doit etre porte est
encore celui appele: ouvrage fin. Mais, e’est un vetement de devoir; et, en realite, le hienfait
re^u de ces personnes et la reconnaissance qu’on leur doit ne sont pas les memes.

Lorsqu’il s’agit de culpahilite entre soi et ces personnes, elles ne peuvent etre assimilees a
des parents preeminents ou plus ages, pour lesquels le vetement de deuil est celui de la periode
d’un an. II en est encore de meme, s’il s’agit de la mere de tendresse ou de la mere d’adoption-
Pour le deuil des epouses des freres aines et cadets de la mere, et pour celui des epoux des
sceurs ainees et cadettes de la mere, on ne porte aucun vetement ; et s’il y a culpahilite entre
soi et ces personnes, elles sont considerees comme des personnes quelconques.

Si quelqu’un est coupable de cruautes envers les petits-enfants en ligne exterieure qui ne
descendent pas de soi (1), ou envers des neveux fils de sceurs, ou hien si on les faitmourir,
on devra, au moment ou le fait se presentera, soupeser les raisons (pii auront pousse le
coupable et, d''apres la nature de I’acte, prononcer la peine; on ne devra pas s’en tenir aux
limites pos4es par les regies sur les vetements de deuil.

(i) C’est-a-diie petits-enfants des autres femmes de I’epoux d’une fille de soi-meme.

16', 'ocr', 'review', false),
(281, '244', 'https://archive.org/download/lerituelfunerair00dumo/page/n281.jpg', '244

REVUE INUO-CHTNOISE

Reciieil codifii’. — U’apres I’article relatif au niai iage enlre parents de rang preeminent et
de rang inferieur (art. 101), sous la phrase : « Celui qui aura epouse une parente appelee
smuraineeou caclette, fille de ses propres tantes paternelles ou oncles et tantes maternels »,
la note explicative entre parentheses dit : Cependant, ces personnes sont des parents pour
lesquels on doit porter le vetenient de deuil dit ; chanvre soyeux ». Ces mots suffisent a faire
voir que ce Tableau romprend essentiellement les enfants males et les filles ; les deux mots :
<1 soi-menie ». ont le meme sens; qu’il s’agisse de personnes deTun ou de I’autre sexe; et dans
les differents mots « enfants » et « petits-enfants », du texte, il n''y en a pas un seul qui ne
comporte egalement le sens des mots gargons et lilies. 11 n''y a done que pour les filles sorties
de la famillepar mariage, que le vetement de deuil doit eire diminuede degre.

Pour ce qui concerne le vftement de deuil relatif aux parents de la famille de la mere,
on doit se reporter aux « regies sur les vetements de deuil », a la note explicative placee sous
la phrase « en deuil de I’a''ieul et de I’a''ieule maternels », ainsi qu’au texte du decret place a la
suite de I’article, relatif a ceux qui frappent un parent de rang preeminent ou plus age du
troisieme degre et au-dessus (art. 286), dansle Titre des rixes et coups.

(Le Code place ici le Tableau des vetements de deuil pour les parents de I’epouse).

Explications coonlonnees. — Les « parents de la ligne exterieure » sont tous les parents de
la famille de la mere ; les parents de la famille de I’epouse ne sont pas des parents de la ligne
exterieure. Dans les lois, lorsqu’il s’agit de culpabilite reciproque entre soi-meme et le pere
et la mere de I’epouse, ceux-ci sont consideres comme des parents de rang preeminent, pour
le deuil desquels on porte le vetement appele « chanvre soyeux ». Les deux articles relatifs a
ceux qui « peuvent reciproquement cacher leurs fautes (art. 31), et a Tatteinte a I’appellation
et a la transgression du devoir (art. 306) », lesassimile encore a des parents pour lesquels on
porte le vetement de deuil de la periode d’un an.

Recueil co7nplet. — Lorsque les tableaux des vetements de deuil, pour les parents en ligne
exterieure et les parents par alliance, contiennent clairement une expression telle que : « pas
de vetement de deuil », alors seulement, on doit considerer ces personnes comme parents en
ligne exterieure ou par alliance, pour lesquels on ne porte pas de vetements deuil, et elles ne
peuvent etre assimilees a des personnes quelconques ; ceci est la regie etablie (1 ). Parmi eux,
on voit, par example, que les enfants des soeurs ainees et cadettes de Tepouse sont inscrits
dans le Tableau, tandis que Tepoux des sceurs ainees et cadettes de la mere n’y est pas inscrit.
Comment se fait-il que le neveu, fds d’une soeur de la mere, soit considere, par rapport au
mari des soeurs ainees et cadettes de sa mere, autrement que comme un parent en ligne
e.xterieure ou par alliance ? C''est que les enfants des sceurs cadettes de I’epouse sont deja
inscrits au Tableau, et que I’onpeut, inversement, deduire quel est leur devoir envers le mari
des sceurs de leurs meres, qui est, par le fait, range parmi les parents en ligne exterieure ou
par alliance, pour lesquels on ne doit porter aucun vetement de deuil (2).

Dans les regies sur les vetements de deuil, dans la categorie des personnes pour lesquelles
on porte le vetement dit <■ ouvrage fin » pendant cinq mois, se trouvent ranges : le deuil des
enfants des soeurs ainees et cadettes, ainsi que celui de leurs filles qui sont encore dans la
famille. Ce casest un de ceux qui sont oublies dans les tableaux {Recueil codifie).

Dans le present Tableau, il n’est question que des enfants des filles ; dans I’enumeration

(t ) II faiit observnr que, dans les lois penales, il y a loujoiirs une disposition pai''ticuliere relative « aux parents pour
lesquels on ne poi le aucun vetement de deuil », e''est-a-dire, en dehors des cinq degres de parente. Mais ceux-la seuls,
qui sont inscrits dans les tableaux, jouisseni du benefice de ces dispositions, et ceux qui ne sont pas inscrits speciale-
rnent au tableau n’y ont pas droit,

(5) Cela est vrai puisque, par rapport au fils d’une .soeur de I’epouse, on est soi-meme le mari d’une soeur de la mere
de cet enfant.', 'ocr', 'review', false),
(282, '245', 'https://archive.org/download/lerituelfunerair00dumo/page/n282.jpg', 'RITUEL FUNERaIRE DES ANNAMITES

245

complete des regies sur les vetemeiits de deuil, il est specifie que les garfons et les lilies
sont consideres de la nieme fafon {Recueil codifie).

^Le Code place ici le Tableau des vetements de deuil pour les trois peres et les huit meres).

Explications coordonnees. — L’enfant encore jeune, qui suit sa mere remariee et habite
avec le nouvel epoux de sa mere, doit a celui-ci la reconnaissance du bienfait de I’education et
de la nourriture ; selon que tous les deux n’ont pas de parents pour qui ils doivcnt porter le
vetement appele « gros ouvrage », ou qu’ils ont tous les deux des parents pour qui ils doivent
porter ce vetement de deuil, le cas est ditferent. Les notes explicatives du Tableau disenta ce
sujet : « C’est-a-di"e, lorsque le nouvel epoux de la mere a, ou non, des enfants ou des petits-
enfants, et que I’enfant a lui-meme, ou n’a pas, des oncles freres aines ut cadets de son propre
pere, ou des freres aines ou cadets ; or, tous ces parents-lii sont des parents pour le deuil
desquels on porte le vetement de la periode d’un an, etnon des parents pour lesquels on doit
porter le vetement appele : gros oiivi’age ; c’est qu’en effet, la regie est applicable a partir du
cas, ou ils ont des parents pour lesquels ils doivent porter le vetement appele « gros ouvrage »,
et que ces parents sont cites, parce que leur deuil est plus leger, pour montrer qu’a fortiori,
la regie est applicable a ceux dont le deuil est plus serieux. Les Hites attachent une plus
grande importance a la propre souche dont on est issu; du moment que I’enfant n’a aucun
parent, pour le deuil desquels il devrait porter le vetement de la periode d’un an, ou le vete-
ment appele « gros ouvrage », la bonte qu’il y aurait a abandonner sa propre souche n’existe
plus. Si le nouvel epoux de la mere n’a non plus aucun parent, pour le deuil desquels
il devrait porter le vetement de deuil de la periode d’un an, ou le vetement dit gros ouvrage,
et comme Tenfant a re?i: [)ersonnellernent de lui le vetement et la nourriture, le desordre ne
peut etre porte dans la souche dont I’enfant est issu, le bienfait qu’il a re^u du nouvel epoux
de la mere ne peut etre oublie ni meconnu ; aussi, cet enfant doit-il porter, pour ce nouvel
epoux de sa mere, le deuil de la periode d’un an pour reconnaitre ce qu’il lui doit. Si tous les
deux ont des parents, pour lesquels le deuil comporte le vetement de la periode d’un an ou le
vetement appele ; gros ouvrage, alors le nouvel epoux de la mere a des parents pour porter
son deuil ; le bienfait que Ton a soi-meme regu est moins important, que le devoir qu’on a a
remplir envers les parents de la souche dont on est issu ; aussi, le vetement qui doit etre porte
pendant ce temps est seulement le vetement ourle, pendant trois mois. 11 en est encore de menie,
dans le cas ou I’enfant a d’abord habite avec le nouvel epoux de la mere, et ou, ensuite, il
n’habite plus avec lui. Bien que le vetement de deuil ne doive etre porte que trois mois, on
n’emploie pas le vetement appele chanvre soyeux, et on emploie le vetement ourle ; c’est-a-
dire que le nouvel epoux de la mere est place au rang du trisaieul de I’enfant ; I’honneur
qu’on lui fait est done encore tres grand. Si I’enfant n’a jamais, jusque la, habite avec le
nouvel epoux de la mere, il n’y a entre eux ni bienfait ni devoir ; pourquoi y aurait-il obli-
gation au port d’un vetement de deuil ''?

S’il y a une nouvelle mere de droile lignee, le vetement de deuil est, ensentiellement, le
vetement coupe pendant trois ans ; si elle s’est remariee, le devoir entre elle et le pere est
eteint : elle devient encore une personne, pour qui on ne porte aucun vetement de deuil, tan-
dis que pour les enfants orphelins, qui n’ont personne autre a suivrepour etre nourris et eleves,
elle est encore une vraie mere; aussi, ceux-la portent pour elle le vetement ourle, pendant la
periode d’un an, et avec baton, comme pour le deuil de leur mere remariee. Mais ceci ne
s’applique qu’a la nouvelle mere de droite lignee. S’il s’agit du nouvel epoux de la mere, on
doit distinguer le cas ou tous les deux, I’enfant et lui, ont, ou n’ont pas, de parents pour le deuil
desquels ils doivent porter le vetement appele: gros ouvrage; ainsi que le cas oiil’enfant, ayant
d’abord habite avec lui, a ensuite cesse d’habiter avec lui; et cela, pour en dMuire quel est le
vetement de deuil qui doit etre porte. En effet, entre les meres, bien qu’il y ait la difference
qui existe entre la mere de naissance et la nouvelle epouse du pere, cependant, pour le nouvel
epoux de la mere, il n’y a qu’un cas.', 'ocr', 'review', false),
(283, '246', 'https://archive.org/download/lerituelfunerair00dumo/page/n283.jpg', '246

REVUE IKDO-CHINOISE

Explications coordonnees. — En outre de !a mere de qui est ne I’enfant, il y a encore liuit
autres meres. Pour la mere de droite lignee, I’importance reside dans la preeminence de sa
position dans la famille. Pour la nouvelle mere de droite lignee, celte importance reside
dans le devoir ; elle est I’epouse du pere, done, elle est la mere des enfants, elle est assimilee a
la mere meme de qui sont nes les enfants.

S’il s’agit de la mere de tendresse ou de la mere adoptive, la reconnaissance qui leur est
due, pour le bienfait regu d’elles, est on ne peut plus grande, aussi le vetement de deuil est
encore le meme. L’ expression : mere adoptive, veut dire que des son enfance, I’enfant a passe
dans line autre branclie de la famille pour y etre eleve. On dit parfois qu’il s’agit ici des enfants
abandonnes, ages de moins de trois ans ; cela est errone ; lorsque quelqu’un recueille et eleve
de jeunes enfants abandonnes, ce sont forcement des enfants qui devaient porter un autre noni
de famille et, d’apres les P>ites, il n’y a pasd’enfant eVun autre nom de famille qui doive porter
le deuil de trois ans. Mais, pourquoi est-il seulement parle de la mere el pas du pere ? C’est (|ue
I’enfant abandonne regoit personnellement le bienfait de I’education et de la nourriture ; et ce
bienfait est le meme (jue pour les enfants nes de ces memes parents ; en sorte que, le vetement
de deuil doit naturellement etre le meme ; cela est sans qu’il soil necessaire de le dire ; les
regies des vetements de deuil ne peuyent aller centre les regies des Rites.

Pour la mere remariee, bien que le devoir soil eteint entre elle et le pere ; pour la mere
divorcee, bien que ce devoir soil eteint entre le pere et elle, cependant, le devoir de I’enfant
envers sa mere ne peut etre eteint et, pour lous deux, il porte le vetement de la periode d’un
an, avec baton.

Les meres de commune lignee sont les meres des freres aines ou cadets et, par devoir, il
faut porter pour elles un vetement de deuil.

La mere de lait est encore une concubine du pere, qui a allaite I’enfant ; mais elle n’est pas
dans les memes conditions que la mere de tendresse, qui est une autre concubine, a laquelle le
pere a ordonne d''elever un enfant dont la propre mere est morte. Aussi, pour la mere de lait,
le deuil comporte seulement le vetement appele : chanvre soyeux. 11 n’est pas question ici d’une
simple nourrice mercenaire.

Explications coordonnees. — Dans le cas du vetement de deuil pour les trois peres et les
buit meres, I’epoux suit toujours la regie relative a I’epoux; et plus loin, dans les «regles sur les
vetements de deuil », il n’y a que pour le deuil de la mere de droite lignee, de la nouvelle mere
de droite lignee, de la mere de tendresse, de la mere adoptive et des meres de commune
lignee, qu''il est dit que le vetement porte par les epouses des Ills est le meme ; pour toutes les
autres cette mention n’existe pas; est-il possible que, pour toutes, ces epouses des lils ne portent
aucun vetement de deuil? 11 faut attendee une solution a cette question.

Explications coordonnees. — Bien que, pour les meres de commune lignee, le deuil comporte
le vetement de la periode d’un an, cependant, dans les lois, elles sont seulement designees par
I’expression « concubine du pere », et ne sont pas comprises dans les parents de rang preemi-
nent ou plus ages, pour lesquels on porte le vetement de deuil de la periode d’un an. Bien que
pour le deuil du nouvel epoux de la mere, avec qui I’enfant habile, le vetement soil celui de la
periode d’un an, cependant, il n’est pas non plus considere, dans les lois, comme les parents
pour le deuil desiiuels en doit porter le vetement de la periode d’un an.

BEGLES SUR LES VfiTEMENTS DE DEUIL

VETEMENT COUPE, TROIS ANS

Le fils, pour son pere et sa mere ; /a fdle encore dans la famille, ou deja accordee; ainsi
(jue la fille dejii mariee mais repudiee et revenue dans la famille, sont dans le meme cas ; il
en est de meme de I’epouse du lils.', 'ocr', 'review', false),
(284, '247', 'https://archive.org/download/lerituelfunerair00dumo/page/n284.jpg', 'RITUEL FUNBRAIRE DES ANNAMITES

247

L’ enfant, pour la nouvelle mere de droite lignee, pour la mere de tendresse, pour la mere
adoptive ; I’epouse du fils est dans le meme cas ; (la nouvelle mere de droite lignee est la
nouvelle epouse du pere remarie ; la mere de tendresse est une autre concubine qui a reyu, du
pere, I’ordre d’elever I’enfant dont la mere naturelle est morte ; I’enfaiit a une mere adoptive
lorsque, des son jeune iige, il a passe dans une autre branche pour continuer la posterite de
quelqu’un).

L’ enfant de commune lignee, pour la mere dont il estne et pour la mere de droite lignee !
I’epouse du fils de commune lignee est dans le meme cas.

Celui qui sert de posterite aun autre homme que son pere, pour le pere et la mere dont il
represente la posterite ; son epouse est dans le meme cas.

Le petit-lils de droite lignee pour faieul et I’aieule, ainsi que pour le bisaieul et la bisaieule,
le trisaieul et la trisaieule, lorsqu’il est devenu leur parent le plus important; I’epouse du petit-
lils de droite lignee est dans le meme cas.

L’epouse pour I’epoux, la concubine pourle chef de famille.

VfeTEMENT OURLE, AVEC BATON, PERIODE D’UN AN

L’enfant de droile lignee et I’enfant de commune lignee, pour les meres de commune lignee;
les epouses des fils de droite lignee et des fils de commune lignee sont dans le meme cas ; (la
mere de commune lignee est une concubine du pere, qui a eu de lui des lils ou des lilies.
La concubine du pere qui n’a ni fils ni fille, ne peut etre appelee mere).

L’enfant, pour sa mere remariee (la mere qui lui a donne le jour, remariee apres la mort
du pere).

L’enfant, pour sa mere repudiee (la mere qui lui a donne le jour et qui a ete repudiee par
le pere).

L’epoux, pour I’epouse (si le pere ou la m^re de I’epoux existe encore, celui-ci ne porte pas
le baton).

VfiTEMENT OURLE, PERIODE D’UN AN SANS BATON

Lesaieuls, pour les petits-enfanls de droite lignee.

Le pere et la mere, pour le fils aine de droite lignee, ainsi que pour I’epouse du fils aine de
droite lignee ; pour tous les fils ; pour les filles encore dans la famille ; pour le fils qui sert de
posterite a un autre personne.

La nouvelle mere de droite lignee, pour le fils aine et pour tous les enfants.

L’enfant du premier epoux, qui a suivi la nouvelle mere de droite lignee remariee aun autre
homme, pour la nouvelle merede droite lignee remariee.

Les neveux, pour leurs oncles, freres aines et cadets de leur pere, et leurs epouses, ainsi (jue
pour leurs tantes, soeurs ainees et cadettes de leur pere, encore dans la famille.

Soi-meme, pour ses propres freres aines et cadets, ainsi que pour les fils de ses propres
freres aines et cadets et leurs filles encore dans la famille.

Le petit-fils, pour son aieul et pour son a''ieule; la petite fille, qu’elle soit encore dans la
famille ou qu’elle en soit sortie par manage, est dans le meme cas.

Celui qui sert de posterite a un autre homme que son pere, pour le pere et la mere dont il est ne .

La fille sortie de la famille par manage, pour son pere et sa mere.

La fille encore dans la famille, qui, bien que fiancee, n’a nimari ni enfants, pour ses freres
aines et cadets, ses sceurs ainees et cadettes, ainsi que pour ses neveux et nieces encore dans
la famille.

La fille fiancee a un homme, pour ceux de ses freres aines ou cadets qui servent de poste-
rit6 a leur pere.', 'ocr', 'review', false),
(285, '248', 'https://archive.org/download/lerituelfunerair00dumo/page/n285.jpg', '248

REVUE INDO-CHINOISE

La femme mariee, pour les fils des freres aines et cadets de son epoux, et pour les filles de
ceux-ia, encore dans la famille.

La concubine, pour la vraie epouse du chef de la famille.

La concubine, pour le pere et la mere du chef de la famille.

La concubine, pour le Ills aine et tous les enfants du chef de la famille, ainsi que pour les
enfants nes d’elle-nieme.

Soi-nieme, pour le nouvel epoux de sa mere, lorsque I’on habite avec lui et que tous deux
ii’ont pas de parents pour lesquels ils devraient porter le vetement de deuil dit; gros ouvrage,
ou un vetement plus severe.

VETEMENT OURLE, CINQ MOIS

Les arrieres-petits-lils, pour leur bisaieul et leur bisaieule ; les arrieres-petites-lilles sont
dans le meme cas.

VETEMENT OURLE, TROIS MOIS

Les deuxiemes arrieres-petits-lils, pour leur trisaieul et leur trisaieule ; les deuxienies
arrieres-petites-filles sont dans le meme cas.

Soi-meme pour le deuxieme epoux de sa mere, lorsqu’on demeure avec lui et que, lous
deux, soi-meme et lui, ont des parents pour le deuil desquels ils doivent porter le vetement
dit : gros ouvrage, ou uii vetement plus severe.

Soi-meme, pour le nouvel epoux de sa mere, lorsque precedemment on a demeure avec
lui, et qu’actuellement on ne demeure plus ensemble (si jusque-la on n’a jamais demeure avec
lui, on ne doit porter aucun vetement de deuil).

GROS OUVRAGE, NEUF MOIS

IfaieuI, pour tous les petits-lils et petites filles encore dans la famille.

L’aieule pour tous les petits-enfants de droite lignee ettous les petits-enfants.

Le pere et la mere pour leurs brus, epouses de tous leurs (ils, et pour leur (ille sortie de
la famille par manage.

Les oncles, freres aines et cadets dupere,et leurs epouses, pour I’epouse deleur neveu, ainsi
que pour leur niece deja sortie de la famille par mariage (I’epouse du neveu. c’est I’epouse
des fils, des freres aines et cadets ; les nieces sont les filles des freres aines et cadets).

La femme mariee, pour I’aleul et faieule de I’epoux.

La femme marine, pour les oncles, freres aines et cailets du pere de fepoux et leur epouse.

Celui qui sert de posterite a un autre homme que son pere, pour ses freres aines et cadets,
ainsi que pour les tantes, soeurs ainees et caileltes du pere, encore dans la famille (du moment
ou on sert de posterite a quelqu’un autre que son pere, il en resulie que le vetement de deuil,
pour les parents de qui on est ne, est toujours diminue d’un degre).

L’epouse dont I’epoux sert de posterite a un autre homme que son pere, pour le pere et la
mere de qui I’epoux est ne.

Soi-meme, pour ses freres aines et cadets de degre, et ses sceurs ainees et cadettes de
degre encore dans la famille (c’est-ii-dire pour les fils et les filles des oncles, freres aines et
cadets du pere).

Soi-meme, pour ses tantes, ainsi que pour ses soeurs ainees et c.adettes qui sont dejii sorties
de la famille par mariage (les tantes sont les soeurs, ainees et cadettes du pere ; les sceurs
ainees et cadettes, ce sont ses propres soeurs ainees et cadettes, a soi-meme).', 'ocr', 'review', false),
(286, '249', 'https://archive.org/download/lerituelfunerair00dumo/page/n286.jpg', 'RITL''EL funkrairp: des annamites

240

Soi-menie, pour les fils de ses freres aines et cadets, lorsque ces fils servent de posterite a
un autre homme que leurpere.

I.a lille sortie dela famille par manage, pour ses oncles de souclie et leur epouse.

La fille sortie dela famille par manage, pour ses freres allies ou cadets, aiiisi que pour les
enfants de ses freres aines ou cadets, de sa propre souche.

La fille sortie dela famille par manage, pour ses tantes de souclie, soeurs ainees et cadettes
desonpere, ainsi que pour les lilies de ses freres aines et cadets encore dans la famille.

OUVRAGE KIN, CINU MOIS

Soi-meme, pour ses oncles aieuls et leur epouse (les propres freres aines et cadets de
raieul).

Soi-meme, pour ses oncles de degre el leur epouse (les freres aines ou cadets de degre du
pere).

Soi-meme, pour ses freres aines et cadets eloigues, ainsi que pour ses soeurs ainees ou ca-
dettes eloignees encore dans la famille.

Soi-meme, pour ses soeurs ainees ou cadettes de degre, sorties de la famille par mariage.

Soi-meme, pour les fils de ses freres aines ou cadets de degre, ainsi que pour leurs lilies
encore dans la famille.

Soi-meme, pour ses tantes-aieules encore dans la famille (c’est-a-dire pour les propres
soeurs ainees et cadettes de I’aieul).

Soi-meme, pour ses tantes de degre encore dans la famille (c’est-a-dire les • soeurs ainees
et cadettes de degre du pere).

Soi-meme, pour les epouses de ses freres aines ou cadets.

L’aieul pour ses petits-lils de droite lignee.

Soi-meme, pour les petits-fils de ses freres aines ou cadets, et pour leurs petites-lilles encore
dans la famille.

Soi-meme, pour Taieul et I’aieule en ligne exterieure ; c’est-a-dire pour le pere et la mere
de sa propre mere a soi). — (I’our le pere et la mere de la nouvelle mere de droite lignee
pendant qu’elle est dans la famille ; les enfants de ( ommune lignee, du vivant de la mere de
droite lignee, pour le pere et la mere de cette mere de droite lignee ; les enfants de com-
mune lignee, pour le pere et la mere de la nouvelle mere de lignee, pendant qu’elle est dans la
famille ; les enfants de commune lignee, (jui ne continuent pas la posterite de leur pere, pour
le pere el la mere de leur propre mere; ceux qui servent de posterite a un homme autre (pie
leur pere, pour le pere et la mere de la mere dont ils continuent la poslerit(3. Les cinq cate-
gories depersonnes citees ci-dessus, portent egalement le meme vetement que [lOur le deuil
du pere et de la mere de leur propre mere. Leur aieule et aieui en ligne ext(irieure, leurren-
dent le meme honneur en portant pour elles le meme viitement de deoil. Les regies sur les
vetements de deuil des frere^ aines et cadets, et des S(Kurs ainees et cadettes de la mere, ainsi
que cedes, relatives aux vetements de deuil imposes ii ces dites personnes en retour, sont les
memes que cedes qui sont relatives au deuil de sa propre meme a soi. 11 en est encore de
nfnime pour les vetements de deuil des tantes paternedes, des freres aines et cadets et des
soeurs ainees et cadettes de la mere. Celui (jui sert de posterite a un homme autre que son
pere, pour le deuil des parents de la mere dont il est ne, porte un viitement diminue d’un
degre. Enfin, les fils de commune lignee (|ui ne continuent pas la lignee de leur p(j‘re, en deuil
dupere et de la mere de leur propre mere, portent le meme vetement de deuil. Si leur pro-
pre mere est une fille nee d’une famille d’esclaves, achetee comme concubine, ou hien si le
pere et la mere de leur pro[ire mere appartiennent a une classe vile, ils ne sont plus compris
dans la presente regie).', 'ocr', 'review', false),
(287, '250', 'https://archive.org/download/lerituelfunerair00dumo/page/n287.jpg', '250

REVUE INDO-CHNIOISE

Soi-tneme, pour les freres aines et cadets et les soeurs ainees et cadettes de sa mere ; (les
frcres sont appeles cicu et les sceurs di). — Le « vetement de devoir » est clairement mentionne
au-dessous de la disposition, relative a Taieule et a Taieul en ligne exterieure).

Soi-meme, pour les enfants de ses soeurs ainees et cadettes ; (c’est-a-dire pour les neveux
en ligne exterieure), ainsi que pour leurs filles encore dans lafamille. — (Le vetement de devoir
est clairement mentionne, au-dessous des dispositions relatives a I’aieul et a Taieule en ligne
exterieure).

Les petits enfants de droite lignee et tons les petits enfants, pour leurs aieules de commune
lignee ; (Les lilies encore dans la famille sont dans le meme cas).

Les conculdnes qui ont donne naissance a des lils ou des filles, pour I’aieule et I’aieule du
chef de la famille.

La femme mariee, pour les petits-lils des freres aines ou cadets de I’epoux ; (c’est-a-dire
les petits-lils-neveux), ainsi que pour les petites-filles des freres aines ou cadets de I’epoux (|ui
sont encore dans la famille (c’est-a-dire pour les petites-filles-nieces).

La femme mariee, pour les tantes de I''epoux ainsi qne pour les soeurs ainees ou cadettes
de I’epoux ; (qu’elles soient encore dans la famille ou sorties de la famille par manage).

l.a femme mariee, pour les freres aines et cadets de I’epoux, ainsi que pour les epouses des
freres aines et cadets de I’epoux.

La femme mariee, pour les fils des freres aines et cadets de degr6 de I’epoux, ainsi que pour
leurs filles encore dans la famille.

La lille sortie de la famille par mariage, pour ses freres aines et cadets de sa propre sou-
clie, ainsi que pour les soeurs ainees et cadettes de degre encore dans la famille.

Celui qui sert de posterite a un homme autre que son pere, pour ses tantes et pour ses
soeurs ainees ou cadettes sorties de la famille par mariage.

CHANVRE SOYEUX, TROIS MOIS
L’aieul, pour les epouses de tous les petits-fils.

Le bisaieul et la bisaieule, pour les arrieres-petits-fils et les deuxienies arrieres-petits-lils ; les
arrieres et les deuxiemes arrieres-petites-filles sont dans le meme cas.

L’aieule, pour les epouses des petits-lils de droite ligne et tous les petits-fils.

Soi-meme, pour sa mere de lait.

Soi-meme, pour ses oncles-bisaieuls et leurs epouses; c’est-a-dire, pour les freres aines et
cadets du bisaieul, ainsi que pour I’epouse de chacun des freres aines ou cadets du bisaieul).

Soi-meme, pour ses oncles de relation et leurs epouses ; (c’est-a-dire, pour les freres aines et
cadets eloignes du pere, et I’epouse de chacun de ceux-la).

Soi-meme, pour les freres aines et cadets de relation, et pour les soeurs ainees et cadettes de
relation encore dans la famille; (c’est-a-dire, pour les freres aines et cadets et les soeurs ainees
et cadettes de soi-meme, en suivant jusqu’au troisieme rameau descendant du meme trisaieul).

Soi-meme, pour ses tantes bisaieules encore dans la famille ; (c’est-a-dire, pour les soeurs
ainees et cadettes du bisaieul).

Soi-meme, pour ses tantes-aieules de relation encore dans lafamille ; (c’est-a-dire, les soeurs
ainees et cadettes de degre de I’aieul).

Soi-meme, pour ses tantes de relation encore dans la famille ; (c’est-a-dire, pour les sceurs
ainees et cadettes eloignees du pere).

Soi-meme, pour ses oncles-aieuls de relation et leur epouse; (c’est-a-dire, pour les freres
aines et cadets de I’aieul, et I’epouse de chacun de ceux-la).

Soi-meme, pour les arrieres-petits-fils des freres aines et cadets, ainsi que pour les arrieres-
petites-filles des freres aines ou cadets, lorsqu’elles sont encore dans lafamille.', 'ocr', 'review', false),
(288, '251', 'https://archive.org/download/lerituelfunerair00dumo/page/n288.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

251

Soi-meme, pour les petites-filles des freres aines et cadets, sorties de la famille par mariage.

Soi-meme, pour les petits-fils des freres aines ou cadets de degre, ainsi que pour les
petites-filles des freres aines et cadets de degre, lorsqu’elles sont encore dans la famille.

Soi-merne, pour les fils des freres aines et cadets eloignes, et pour leurs filles encore dans
la famille.

Soi-meme, pour les tantes-aieules, les tantes de degre, et pour les soeurs ainees et cadettes
eloignees, sorties de la famille par mariage; (les tantes-aieules sont les soeurs ainees ou cadettes
de faieul ; les tantes de degre sont les soeurs ainees et cadettes de degre du pere).

Soi-meme, pour les filles des freres aines et cadets de degre, sorties de la famille par ma-
riage.

Soi-meme, pour les enfants des tantes paternelles (c’est-a-dire, les propres enfants des soeurs
ainees et cadettes du pere). — (Le vetement de devoir est clairement mentioiine, au-dessous
de la disposition relative au deuil (le I’aieul et de faieule en ligne exterieure).

Soi-meme, pour les enfants desoncles maternels (c’est-a-dire, les enfants des freres, aines et
cadets de sa propre mere). — Le vetement de devoir est clairement mentionne au-dessous
de la disposition relative au deuil de I’aieul et de faieule en ligne exterieure).

Soi-meme, pour les freres aines et cadets paries tantes maternelles (c’est-a-dire, les fils des
soeurs, ainees et cadettes de sa propre mere a soi). — (Le vetement de devoir est clairement
mentionne, au-dessous de la disposition relative a I’aieul et a faieule en ligne exterieure).

Soi-meme, pour le pere et la mere de fepoux.

Soi-meme, pour son gendre.

Soi-meme, pour ses petits-enfants, filles et gargons, en ligne exterieure ; (c’est-a-dire, les
enfants des deux sexes d’une fille) — Le vetement de devoir est clairement mentionne au-
dessous de la disposition relative a faieul et a faieule en ligne exterieure).

Soi-meme, pour fepouse d’un petit-fils d’un frcre aine ou cadet ; (c’est-a-dire, fepouse d’un
petit-fils-neveu).

Soi-meme, pour fepouse d’un fils d’un frere aine ou cadet de degre ; (c’est-a-dire, fepouse
d’un neveu de degre).

Soi-meme, pour fepouse d’uii frere aine ou cadet de degre.

La femme mariee, pour le bisaieul, la bisaieule, le trisaieule et la trisaieule de fepoux.

La femme mariee, pour les oncles-aieuls de fepoux et leurs epouses, ainsi que pour les tantes-
aieules de fepoux qui sont encore dans la famille.

La femme mariee, pour les oncles de degre de f 6poux et leurs epouses, ainsi que pour les
tantes de degre de fepoux qui sont encore dans la famille. (Les tantes de degre de fepoux, sont
celles qui sont nees des oncles-aieuls du pere et de leurs epouses).

La femme mariee, pour les freres aines et cadets, et les soeurs ainees et cadettes de degre
de fepoux, ainsi que pour les epouses des freres aines et cadets de degre de fepoux.

La femme mariee, pour les fils et les filles, encore dans la famille, des freres aines et cadets
eloignes de fepoux.

La femme mariee, pour la fille, sortie de la famille par mariage, du frere aine ou cadet de
degre de fepoux.

La femme mariee, pour fepouse du fils d’un frere aine ou cadet de degre de fepoux (c’est-
a-dire fepouse d’un neveu de degre).

La femme mariee, pour les petits-fils et les petites-filles encore dans la famille, des freres
aines et cadets de degre de fepoux.

La femme mariee, pour fepouse d’un petit-fils d’un frere aine ou cadet de fepoux (c’est-a-
dire pour fepouse d’un petit-fils-neveu).

La femme mariee, pour la petite fille d’un frere aimi ou cadet de fepoux, lorsqu’elle est
sortie de la famille par mariage.

La femme mariee, pour les arrieres-petits-fils etlesdeuxiemes arrieres-petits-fils de fepoux,', 'ocr', 'review', false),
(289, '252', 'https://archive.org/download/lerituelfunerair00dumo/page/n289.jpg', '252

REVUE INDO-CHINOISE

ainsi que pour les arrieres-petites-filles et deuxiemes arrieres-petites-filles encore dans la
famille.

La femme mariee, pour les arrieres-petits-fils d’un frere aine ou cadet de I’epoux ; (c’est-a-
dire, un arriere-petit-fils-neveu''i ; I’arriere-petite-fille est dans le meme cas.

La femme mariee, pour un parent en ligne extmeure ou par alliance del’epoux, ayant droit,
de la part de celui-ci, au vetement appele; ouvrage fin.

La iille sortie de la famille par manage, pour les oncles-aieuls de sa souche et leurs epouscs,
et pour les tantes-aieules encore dans la famille.

La Iille sortie de la famille par mariage, pour les oncles de degre de la souche et leurs
epouses, et pour les tantes de degre encore dans la famille.

La fille sortie de la famille par mariage, pour les fds et filles, encore dans la famille, des
freres aine-; et cadets de degre de la souche.', 'ocr', 'review', false),
(290, '253', 'https://archive.org/download/lerituelfunerair00dumo/page/n290.jpg', 'RITUEL PUNERAIRE DES ANNAMITES

253

Art. 338. — Des personnKv«! en deuil, et des religieux rouddhistes ou de la secte de

Dao, coupables de eornication.

Les personnes en deuil de leur pere, de leur mere ou de leur epoux, iiinsi que les Religieux
et Religieuses bouddhistes ou de la secte de Dao, qui auront commis un acte de fornication
seront, dans chaque cas, punis de la peine edictee centre les personnes quelconques, coupables
de fornication, augmentee de deux degres ; la personne coupable de fornication avec eux sera
punie, d’apres les dispositions relatives aux personnes quelconques, coupables de fornication,
(art. 332'' ; (S’il y a viol, I’amant sera puni de la strangulation avec sursis, et la femme ne sera
pas incriminee).

Comment wire. — Commettre un acte de fornication pendant le deuil du pO‘re, de la mere,
du pere ou de la mere de I’epoux, ou pendant le deuil de I’epoux, c’est oublitr le cbagrin et
se livrer au plaisir ; pour ceux qui sont sortis de leur famille et qui commettent un acte de
fornication, ils se souillent et violent les regies de purete et de chastete, qui leur sont impo-

sees ; c’est pourquoi ils sont punis la peine de I’un des trois cas, de fornication avec accord, de

fornication lorsque la femme a un epoux, ou de fornication avec entrainement; dans chaque cas
augmentee de deux degres. « La personne coupable de fornication avec eux », est une expres-
sion qui designe indiflferement un homme ou une femme; mais il s’agit toujours d’une personne
qui n’est pas en deuil, ou qui n’est pas sortie de sa famille ; et cette personne est, d’ailleurs,
punie d’apres les dispositions relalives aux personnes quelconques coupables de fornication ;
elle n’est pas comprise dans la disposition qui present raugmentation de deux degres. f.es
Religieux et Religieuses, bouddhistes etautres, sont toujours contraints a rendre leur diplome ;
ils subissent la pleine de la cangue, selon le decret ci-apres, et sont renvoyes, apres I’execu-
tion de leur condamnation, pour etre reinscrits comme gens du [leuple a leur lieu primitif
d’inscription.

Explications coordoiinees. — « Etre en deuil du pere ou de la mere », est une expression
qui s’applique indistinctement aux personnes des deux sexes. « Etre en deuil de I’epoux », est
une autre expression qui s’applique indistinctement a I’epouse et aux concubines. 11 n’est pas
parle des petits-enfants en deuil de leur aieul ou de leur aieule, pareeque, bien que de I’aieul
et de I’aieule aux petits-enfants le bienfait soit considerable, la regie relative au vetement porte
pour leur deuil est rnoins severe et ils doivent, dans ce cas, etre consideres comme des per-
sonnes quelconques ».', 'ocr', 'review', false),
(291, '254', 'https://archive.org/download/lerituelfunerair00dumo/page/n291.jpg', '254

REVUE INDO-CHINOISE

Art. 245. — De la violation des tombes

Celui qui aura supprime ou creuse un tumulus ou une tombe, jusqu’a voir le cercueil exterieur
ou le cercueil interieur, sera puni de cent coups de tru-ang et de I’exil a trois mille li ; celui
qui aura ouvert les cercueils exterieur et interieur, jusqu’a voir le cadavre, sera puni de la
strangulation ’(avec sursis) ; si les tombes ont ete supprimees, sans qu’on ait rendu visible le
cercueil interieur ou exterieur, la peine sera de cent coups de tru-o-ng et de trois ans de tra-
vail penible; (il en est encore de meme, lorsqu’il ne s’agit que de tombes, ou Ton n’a enterr6
que I’esprit dvoque, d’une personne morte au loin, ou dont le cadavre a et^ perdu. Les co-au-
teurs sont punis d’une peine moindre d’un degre). S’il s’agit de tombes (tres anciennes) qui,
auparavant, etaient deja elTondrees ; ou bien, s’il s’agit du vol du corps enseveli, dans la biere
((ui n’est pas encore transportee au lieu de sepulture, ni enterree, (que le cadavre soil deja
enseveli mais pas encore transporte au lieu de sepulture, ou qu’il soit deja transporte mais pas
encore enterre), les coupables seront punis de quatre-viiigt-dix coups de triro ng et de deux ans
et demi de travail penible; si les cercueils exterieur et interieur ont ete ouverts pour voir
le corps, la peine sera encore la strangulation (culpabilite relative). Ceux qui se seront empares,
en les volant, d’objets quelconques, de briques, ou de pierres, seront punis en tenant compte de
la valeur du produit de I’acte illicite, en prononpant conformement aux dispositions relatives
aux vols quelconques, et dispenses de la marque. — Si des parents, de rang inferieur ou plus
jeunes, suppriment des tumulus ou tombes de parents de rang preeminent ou plus ages, (de I’un
des cinq degres pour lesquels il existe un vetement de deuil), ils seront juges comme desper-
sonnes quelconques ; s’ils ont ouvert les cercueils exterieur et interieur de fagon a voir le
corps, ils seront punis de la decapitation (avec sursis); s’ils ont jete le cadavre et vendu le
terrain de sepulture, la faute sera encore la meme ; I’acheteur du terrain, et les temoins-cau-
tions, s’ils ont connaissance dela nature des fails, seront, chacun, punis de qualre-vingts coups
de Iru''O''ng ; et on poursuivra la restitution du prix de vente qui sera confisque a I’Etat ; la lerre
fera retour aux parents de la meme souche ; s’ils n’ont pas eu connaissance de la nature des
fails, ils ne seront pas incrimines. Si des parents, de rang preeminent ou plus ages, suppriment
les tumulus ou tombes de parents de rang inferieur ou plus jeunes, de I’un des cinq degres
pour lesquels il existe un vetement de deuil), et ouvrent les cercueils exterieur et interieur, de
faijon a voirle cadavre, s’il s’agit de tombes de parents du cinquieme degre, la peine sera de
cent coups de tru-o-ng et de trois ans de travail penible ; si c’est la tombe d’un parent de quatrieme
degre et au-dessus, dans chaque cas, la peine sera diminuee proportionnellement d’un degre. Ceux
(aieui ou aieule, pere ou mere), qui supprimeront les tumulus ou les tombes de leurs enfants ou
petits-enfants, et qui auront ouvert les cercueils exterieur et interieur de fafon a voir le cadavre,
seront punis de quatre-vingts coups de tru-o-ng. Ceux qui, pour des motifs valables et selon les
ISites, transporterontun tombeau etle changeronlde place, (qu’il s’agisse de parents de rang pree-
minent ou de rang inferieur), ne seront jamais incrimines. — Ceux quiauront lacere et detruit le
cadavre d’une autre personne, oubienqui auront jetele cadavre a I’eau, seront, dans cbaque cas,
punis decent coupsdetru-ong etdet’exil a trois mille li ; (cela serapporle au cadavre qui est encore
(Ians la maison, ou qui est dejaau dehors mais pas encore transporte au lieu de sepulture et
enterre ; et ou on le lacere, on le brule, ou on le detruit d’une fapon quelconque. Si le cadavre
est deja transporte au lieu de sepulture et enterre, on jugera les coupables, selon la presente
loi relative a la violation de tombe eta I’ouverture des cercueils jusqu’a voir le cadavre, et on
suivra la disposition la plus severe). Ceux qui auront detruit ou jete le cadavre (pas encore
enterre), d’un parent de rang preeminent ou plus Age liu cinquieme degre et au-dessus, seront
punis de la decapitation (avec sursis). Ceux qui auront jete et abandonne, sans cependant faire
disparaitre et perdre (le cadavre d’une autre personne ou d’un parent de rang preeminent ou
plus age ; ou bien qui auront (abimd meme seulement), coupe les cheveux ; ou bien qui auront
fait des blessures (au cadavre) seront, dans chaque cas, punis d’une peine moindre d’un degre', 'ocr', 'review', false),
(292, '255', 'https://archive.org/download/lerituelfunerair00dumo/page/n292.jpg', 'RITUEL PUNERAIRB DES ANNAMITES

255

(si le coupable est une persone quelconque, il sera puni de I’exil diminue d’un degre ; si
c’est un parent de rang inferieur on plus jeune, il sera puni de la decapitation, diminuee d’un
degre). — S’il s’agit (de la deterioration ou de I’abandon) d’un (cadavre) parent d’un rang
inferieur ou plus jeune du cinquieme degre et au-dessus, dans cbaque cas, les coupables
seront punis comme des personnes quelconques (qui detruisent ou jettent un cadavre), et la
peine sera proportionnellement (au degre de parente deduit du vetement de deuil) diminuee
d’un degre. (ieux qui auront detruit, ou jete et abandonne, le cadavre d’un enfant ou d’un
petit enfant, seront punis de quatre-vingts coups de tru-ong. Les enfants et petits-enfants qui
auront detruit et abandonne le cadavre de leur aieul, de leur aieule, de leur pere ou de leur
mere; (ainsi que les esclaves, ou personnes louees pour un travail, qui auront abandoned
ou detruit le cadavre du chef de la famille seront, sans discerner si le cadavre a ete
depece, aneanti et perdu, ou non), punis de la decapitation avec sursis ; (la loi ne con-
tenant pas de dispositions, relatives a I’epouse et aux concubines qui detruisent et jettent
le cadavre de I’epoux, si ce fait est commis, on doit leur appliquer la loi, relative au meme
fait, lorsqu’il s’agit du cadavre d’un parent de rang preeminent ou plus Age du cinquieme
degre et au-dessus; rendre compte, et demander une decision). — Ceux qui, en fouil-
lant la terre, auront trouve un cadavre (sans proprietaire), et qui ne I’auront pas immediate-
ment reconvert et cache, seront punis de quatre-vingts coups de tru-o-ng. Ceux qui, en voulant
enfumer des renards et autres betes puantes, terrees dans des tumulus ou les tombes d’autrui,
auront brule les cercueils exterieur et int^rieur contenus dans ces tombes, seront punis de
quatre-vingts coups de trtro-ng et de deux ans de travail penible ; si le cadavre a ete brule,
la peine sera de cent coups de tru-ong et de trois ans de travail penible ; s’il s’agit de tombes
de parents de rang preeminent du cinquieme degre et au-dessus, dans cbaque cas, la peine
sera proportionnellement augmentee d’un degre ; (si les cercueils exterieur et interieur ont ete
bruies, dans cbaque cas, on augmentera la peine, qui deviendra celle de quatre-vingt-dix
coups de tru-o-ng et deux ans et demi de travail penible ; si le cadavre a etebrAie, on augmen-
tera proportionnellement la peine, qui deviendra de cent coups de tru-o-ng et I’exil a deux
mille li; I’augmentation, proportionnelle au degre de parente deduit du vetement de deuil, ne
pent pas aller jusqu’a rendre, illogiquement, la peine plus grave que lorsqu’il s’agit de I’aieul,
de I’aieule, du pere ou de la mere) ; s’il s’agit de tombes de parents de rang inferieur ou plus
jeunes, dans cbaque cas, (d’aprAs le degre de parente deduit du vetement de deuil), on dimi-
nuera proportionnellement d’un degre, la peine edictee lorsqu’il s’agit de personnes quelcon-
ques. Si des enfants ou petits-enfants enfument des renards ou autres betes puantes, terrees
dans les tombes ou tumulus de leur aieul, de leur aieule, de leur pere ou de leur mere, oubien
si des esclaves, ou personnes louees a gages pour un travail, commettent les memes faits relati-
vement a la tombe du chef de la famille, la peine sera de cent coups de truro-ng ; si les cercueils
interieur et exterieur ont ete bruies, la peine sera de cent coups de trtro-ng et de trois ans de
travail penible ; si les corps ont ete bruies, la peine sera la strangulation (avec sursis). —
Ceux qui auront nivel6 les tumulus ou tombes d’autrui, pour etablir des rizieres ou des jardins
(bien qu’ils n’aient pas mis en vue les cercueils exterieurs et interieurs), seront punis de cent
coups de trtro-ng (et d’ailleurs obliges de retablir les choses dans leur etat r6gulier). Ceux qui
auront illicitement enterre, dans un terrain de sepulture appartenant a quelqu’un, seront punis
de quatre-vingts coups de trtro-ng, et il leur sera assigne un delai dans lequel il devront enlever
leurs tombeaux. (Si on nivelle les tumulus ou tombes, des parents de rang preeminent,
pour exploiter le terrain et en tirer profit, ou pour le vendre a quelqu’un, le fait sera
seulement juge selon le fait d’escroquerie, sans qu’il puisse etre fait application de la loi, rela-
tive A I’abandon des cadavres et a la vente des terrains de sepulture ; si la peine deduite de la
valeur du produit de I’acte illicite est plus legere, on appliquera d’ailleurs la peine, de cent
coups de tru-ong. Si I’acheteur a connaissance de la nature des faits, il sera passible de la
peine edictee par la disposition la plus severe, de la loi sur ce qui ne doit pas etre fait (art. 351 ) ;', 'ocr', 'review', false),
(293, '256', 'https://archive.org/download/lerituelfunerair00dumo/page/n293.jpg', '256

REVUE INDO-CHINOISE

on poursuivra la reslitution duprix, qui seraconfisque a I’Etat. S’il n’en a pas connaissance, on
poursuivra la restitution du prix, qui sera rendu a son proprietaire). — Si, dans les limites de
lenr territoire, il se trouve quelque cadavre liuniain, les Chefs de village et les voisins qui n’en
rendront pas conqite a I’autorite conipeti nte, pour qu’elleprocedeaux constatations etenquetes
niediro-legales, et qui le trans|iorleront de leur propre autorite dans un autre lieu, ou bien qui
I’enterreront et le cacheront, seront punis de qualre-vingts coups de tru-o''ng ; s’il en est
resulte la perte ou disparilion du cadavre, la peine (du principal coupable) sera de cent
coups de trirong ; si on a lacere et detruit le cadavre, ou bien si on I’a jete al’eau, la peine
(du principal coupable) sera de soixante coups de triro-ng et d’un an de travail penible ; (les
personnes qui auront lacere ou jete le cadavre seront d’ailleurs possibles de I’exil). Si le
cadavre a ete jete ouabandonne, mais n’est pas perdu, oubien, si on a seulement coupe les
cbeveux, ou entin si on y a fait des blessures, dans cbaque cas, la peine sera diminuee d’un
degre (et sera de cent coups lie tru''ong). Si les voisins ou Chefs de village ont eux-memes
comniis ces mutilations ou detruit le cadavre, il seront d’ailleurs possibles de la peine de I’exil.
si, a cause de cela, on s’est empare, en les volant, des habits et vetements, on prononcerala
peine en tenant coinpte du produit de Taction illicite, i t conformement aux dispositions sur le
vol furlif ; les coupables seront dispenses de la marque.

{Cumnicn>aire). — H y a plusieurs regies ou modes pour etablir les tombeaux : Ceux qui
sont eleves au-dessus du sol, sontappeles Phan (1) ; ceux qui sont composes d’une enveloppe
de terre, sont appeles Trung, ou tumulus ; ceux qui sont au niveau du sol, sont appeles
M6 (o). Quiconque detruit ou creuse les tumulus ou tombeaux appurtenant a autrui, lorsque le
trou est dejii ouvert et creuse, et les cercueils exlerieur et interieur exposes a la vue, est puni
de cent coups de tru ong et ile Texil a trois mille li ; si le coupable a deja ouvert les cercueils
exterieur ct interieur, de fagon a exposer le cadavre a la vue, la peine est la strangulation. Si,
bien ijue la tombe soit deja ouverte et renversee, on n’apas encore creuse et penetre, jusqu’a
alteindre les cercueils exterieur et interieur, la peine est de cent coups de triro-ng et de trois
ans de travail penible. S’il s’agit de la tombe de Tame evoquee d’un cadavre perdu, quoi qu''en
realite iln’y ait pas de cadavre dans cette tombe, les violations sont punies absolument comme
si elle en contenait un, etcela, pour renforcer la gravite atticheeau fait de violation de tombe
ou d’ouverture d’un cercueil, S’il s’agit de tumulus ou de tombes d’autrui, remontant a une
epoque cloignee, qui etaient deja effondres ou renverses, ou deja ouverts ; ou bien s’il s’agit
des cas on le corps, etant deja enseveli dans la biere, n’a pas encore ete transporte ala tombe
selon Tordinaire des ceremonies ; ou encore, si le cadavre etait deja transporte a la tombe et
pas encore enterre, et que quelqu’un vole le cercueil avec le cadavre qu’il contient, la peine
est de (jualre-vingt-dix coups de tru-ong et de deux ans et demi de travail penible. En effet,
la tombe etant deja effondree et renversee, les cercueils exterieur et interieur sont deja expo-
ses h la vue et, s’il s’agit des cas ou la biere n’est pas encore portee a la tombe, ou pas encore
enterree, cette tombe n’est pas encore tinie, et le cas n’est plus le meme que lorsqu’il y a sup-
pression, ou renversement et creusement de la tombe pour voler; aussi, la peine est-elle plus
legere de deux degres. Si le coupable a ouvert le cercueil de fa^on a voir le cadavre, il est
encore passible de la strangulation et la culpabilite est absolue ; ici, la culpabilite est relative,
et la peine est commuee en cinq ans de travail penible, parceque, dans le premier cas, la peine
de Touverture du cercueil etant la strangulation, lorsqu’il n’y a pas destruction et ouverture
de la tombe avant Touverture du cercueil, il y a en somme une difference entre les deux actes.

(1) Phan : On eleve un tumulus dans lequel en creuse ensuite la fosse.

(2) Trung: Le cercueil est place sur la terre, el on eleve un tumulus par dessus.

(3) M6 : On creuse la iosse dans la terre, comme cela se pratique en Europe.', 'ocr', 'review', false),
(294, '257', 'https://archive.org/download/lerituelfunerair00dumo/page/n294.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

257

Ceux qui se sent seulement empares, en les volant, d’objets, de briques, ou de pierres sont
punis en tenant compte du proiluit de I’acte illicite, confonneinent aux dispositions de la loi
relative aux vols quelconques et dispenses de la marque. Compter le produit de I’acte illicite
pour determiner la peine e’est la regie relative au vol furtif; ici, il n’est pas dit : ft vol furtif »,
et il est dit : « vol quelconque »; on doit, selon le fait, appliquer la loi relative aux vols d’ar-
bres dans les terrains de sepulture (art. ''232), ou bien la loi relative au vol d’objets ou de
clioses que personne ne garde et ne surveille (art. 240), pour prononcer la peine. Mais ceci
se rapporte exclusivement aux tombes dont il est parle plus haul et qui ont deja ete ouvertes,
ou qui sont deja en ruines, et lorsqu''il n’y a pas destruction et ouverture prealable de la tombe
pour voler. Si le coupable a detruit la tombe et I’a creusee pour voler, s’il n’est pas alle jus-
qu’aux cercueils, il est passible de la peine du travail penible ; si, de quelque fafon que ce
soit, il a mis les cercueils au jour, i! est passible de la peine de I’exil ; comment la peine deduite
de la valeur du produit de I’actioii illicite pourrait-elle etre plus severe que celle-ci ? Tout ce
qui precMe se rapporte toujours aux personnes quelconques. -Si des parents du rang inferieur
ou plus jeunes de Tun des cinq degres pour lesquels il existe un vetenient de deuil, ont detruit
ou creuse les tumulus ou tombes de parents du rang preeminent ou plus ages, jusqu’a mettre
les cercueils en vue, la peine est I’exil ; s’ils n’ont pas atleint les cercueils, la peine est le
travail penible. Bien que la nature de ces actes soit plus grave, la peine ne pent cependant pas
cHre augmentee, et e’est pour cela qu’elle est lixee conime pour les personnes quelconques. S’ils
sont alles jusqu’a ouvrir les cercueils et a exposer le cadavre a la vue, la peine est la decapita-
tion ; I’atrocite du fait est extreme et on nepeutplus ne prononcer que la strangulation, comnie
lorsqu’il s’agit de personnes quelconques. S’ils jettent et abandonnent le cadavre d’un parent
de rang preeminent ou plus age et vendent le terrain de sepulture a une autre personne, ils
sont encore possibles de la peine de la decapitation, coniine lorsqu’il s’agit de I''ouverture du
cercueil pour voir le cadavre. Celui quiachete le terrain, ainsi que les temoins-cautions qui ont
connaissance des circonstances de renversement et d’ouverture des tombes et de I’abandon
des cadavres sont, chacun, punis de quatre-vingts coups de truong ; le prix du terrain,
obtenu par ces parents de rang inferieur ou plus jeunes, est rembourse et confisque a I’Etat •
le terrain fait retour aux parents de la meme souche. Si les cadavres peuvent etre retrouves,
ils sont reenterres. Si les acheteurs et les temoins n’ont pas eu connaissance de la nature des
faits, ils ne sont pas incrimines. Si les coupables ont jete et ab indonne le cercueil avec le corps,
on ne peut pas dire qu’ils ont jete le cadavre; s’ils ont veiidu la terre avec les tombes, on ne
pent pas dire qu’ils ont renverse et detruit les tombes ; la loi ne contient aucun texte precis pour
ces faits, on doit les comparer et les assiiniler a d’autres faits et gracluer la peine. Si des parents
de rang preeminent ou plus ages, suppriment ou detruisent les tumulus ou tombes de parents du
rang inferieur et ouvrent les cercueils de faqon a voir le corps, la peine est etablie selon le
degre dela parenle, determine par les regies sur les vetements de deuil : s’il s’agit de parents
du cinquieme degre, la peine est de cent coups de Irirong et de trois ans de travail penible ;
s’il s’agit de parents du quatrieme degre, elle est de quatre-vingt-dix coups de tru-p-ng et de
deux ans et demi de travail penible; s’il s’agit de parents du troisieme degre, elle est de
quatre-vingts coups de tru-p-ng et de deux ans de travail penible ; s’il s’agit de parents du second
degre, elle est de soixante-dix coups de trirpng et de un ans et demi de travail penible, e’est
pourquoi le texte dit que la peine diminue proportionnellement d’un degre dans chaque cas .
Si I’aieul ou I’aieule, le pere ou la mere detruisent et creusent les tumulus et tombes de
leurs enfants et petits-enfants, et ouvrent les cercueils de fapon a voir les corps, la peine estde
quatre-vingts coups de tru-png.

Tout ce qui precede se rapporte au cas ou les tombes sont detruites et ouvertes sans causes
legitimes; aussi, les faits sont-ils punis de peines de divers degres; si quelqu’un, ayant pour
cela des motifs serieux, transporte et change une sepulture de place en se conformant aux rites,
alors on ne s’occupe plus de savoir si e’est un parent de rang preeminent ou inferieur, plus age

Riiuel funeraire. 17', 'ocr', 'review', false),
(295, '258', 'https://archive.org/download/lerituelfunerair00dumo/page/n295.jpg', '258

REVUE INDO-CIIINOISE

ou plus jeune, et le fait n’est jamais puni; du moment oil il est dit: en se conformant aux
rites et en accomplissant les ceremonies, comment pourrait-il etre puni? Lorsqu’il s’agit de
parents He rang preeminent qui detruisent les tombes de parents de rang inferieur, la loi
traite dans une disposition speciale de ce qui est relatif aux tombes des enfants et des petits-
enfants des coupables; lorsqu’il s’agit de parents de rang inferieur qui violent les tombes de
parents de rang preeminent, il n’est pas specialement parle du cas des tombes de Taieul ou de
I’aieule, ou du pere, ou de la mere; done, le cas est encore compris dans la disposition gene-
rale relative ala violation des tombes des parents de rang preeminent. — Dans les cas ci-dessus,
il est parle d’exposer le cadavre a la vue ou de Jeter le cadavre ; ce sont egalement des cir-
constances du fait de detruire et de creuser les tombes; ici, il est question de detruire et de
Jeter ou abandonner; done, il est question du cadavre d’une personne morte, pas encore place
dans le cercueil. Si quelque personne est morte, soit dans une maison, soit au dehors, et
(ju’avant (|ue son cadavre ait ete enseveli et transporte selon les rites, quelque personne,
mue par un sentiment de baine, s’en empare et le brule ou le lacere, ou bien le Jette a I’eau,
et qu’il en resulte que le corps en question disparait ou est aneanti, dans ebaque cas la peine
est de cent cou{)s de tru ong et I’exil a trois mille lis.

Si un parent de rang inferieur ou plus Jeune lacere ou Jette le cadavre d’un parent de rang
[ireemident ou plus age decede, du cinquieme degre et au-dessus Jusqu''au second degre, la
peine est la decapitation. Si, bien qu''il ait Jete le cadavre, ce cadavre n’apas ete perdu, e’est-a-
dii-e s’il peut etre retrouve, si, bien qu’il ait deteriore, il n’a fait que couper les cheveux ou
faire des blessures, e’est-a-dire si le cadavre est encore entier, dans chaque cas, la peine du
coupable est diminuee d un degre. Si le coupable est une personne quelconque, la peine de
I''exil est diminuee d’un degre et devient cent coups de tru-qng et trois ans de travail penible;
s’il s’agit du cadavre d’un parent de rang preeminent ou plus age, la peine de la ilecapitation est
diminuee d’un degre el devient de cent coups de trirong et de I’exil a trois mille lis. Si un
parent de rang preeminent ou plus age detruit ou Jette le cadavre d’un parent de rang inferieur
ou })lus Jeune du cinquieme degre et au-dessus Jusqu’au deuxieme degre, dans chaque cas il
est puni comnie une personne quelconque avec diminution proportionnelle d’un degre, de
sorte (jue pour un parent du cimjuieme degre, la peine est de cent coups de tru-ong et de trois
ans de travail [lenible; pour un parent du ipiatrieme degre, elle est de quatre-vingt-dix coups
de truong et deux ans et demi de travail penible, pour un parent de troisieme degre elle est
de (luatre-vingls coups de truong et deux ans de travail penible; pour un parent du second
degre, elle est de soixante-dix coups de tru-ong et de un an et demi de travail penible.

Si I’aieul ou I’aieule, le pere ou la mere deteriorent el jettent le cadavre de leur enfant ou
petit-enl’ant, la [mine est de (juatre-vingts coups de tru-ong. Quant aux enfants ou petits-enfants,
(|ui deteriorent ou jettent le cadavre de leur aieul ou de leur aieule, de leur pere ou de leur mere,
ou bien aux esclaves ou serviteurs salaries ([ui deteriorent et Jettent le cadavre du chef de la
famille, ils sont pnnis de la peine de la decapitation. Dans les deux cas il sufllt que le cadavre
soit abandonne ou Jete; .s’il n’est pas perdu ou si Ton n’a fait que couper leS cheveux ou fait
quelques blessures, ce ne sont pas des motifs suftisants pour que la peine soit diminuee. La
gravite du fait est extreme; aussi la note explicative entre parentheses dit qu’on ne distingue
pas s’il y a eu, ou non, mutilation ou perte du cadavre. Dans ce qui precede, il est parle de
creuser et de violer les tombes ou de Jeter les cadavres, et dans tous les cas, la loi suppose la
volonte du coupable. G’est pour cela que le present paragraphe traite des cas ou ces faits ne
resultent pas de la volonte du coupable.

Si une personne trouve, en creusant dans sa propre terre, le cadavre de quelqu’un, primiti-
vement, elle ignorait que ce cadavre s’y trouvat et e’est par accident qu’elle a commis le
fait de violer et de creuser une tombe; elle doit aussitot recouvrir et enterrer ce cadavre; si
elle ne le recouvre et ne I’enterre pas de suite, alors la violation de la tombe ne vient pas de
sa volonte mais I’exposilion du cadavre ne peut pas ne pas etre punie, aussi la loi edicte,
centre I’auteur de celte exposition, la peine de quatre-vingts coups de trirong', 'ocr', 'review', false),
(296, '259', 'https://archive.org/download/lerituelfunerair00dumo/page/n296.jpg', 'RITUEL PUNERAIRE DES ANNAMITES

259

Si Ton emploie le feu et la fumee pour enfumer dans les tumulus ou tombes d’autrui des
renards ou autres betes puantes, I’idee primitive n’est pas de violer, de deplacer, ou d’abi-
mer ces tombes; si, cependant, les cercueils exterieur et interieur et le cadavre sont consumes
par le feu, ce dernier fait provient de ce qu’on a enfume les renards et les betes en question :
bien qu’il n’y ait la dedans aucune intention de violer ou de creuser ces tombes, ou de dete-
riorer et de Jeter des cadavres; cependant, pour le mort, il y une injure re^ue, injure qui
consiste dans la violation et dans I’ouverture de la tombe, ou dans la destruction du corps.
Si le feu a attaint les cercueils exterieur et interieur, la peine est de quatre-vingts coups de trirong
et de deux ans de travail penible ; si le feu a atteint le corps, la peine est de cent coups de
trirong et de trois ans de travail penible.

Tout ce qui precede est relatif aux tumulus et tombes de personnes quelconques ; si c’est
dans les tumulus ou tombes de parents a I’un des degres pour lesquels il existe un vetement de
deuil, qu’on a enfume des renards et betes puantes, et qu’il en resulle I’incendie des cercueils
et des cadavres, alors, selon qu’il s’agit de parents de rang jireeminent ou plus ages, ou de
jiarents de rang inferieiir ou plus jeunes, la peine est graduee d’une fayon distincte ; si des
parents de rang inferieur sont coujiables de ces faits envers les cendres de parents de rang
preeminent ou plus ages depuis le cinquieme degre jusqu’au second, on ne distingue pas le
degre de La parente et la peine est unique ; dans cbaque cas la peine est proportionnellement
augmentee d’un degre : si le feu a atteint les cercueils, elle est de quatre-vingt-dix coups de
triroaig et de I’exil a deux mille lis. lei, I’expression : augraenter proportionnellement d’un
degre dans cbaque cas, veut dire qu’aux peines des deux cas d’incendie des cercueils et d’in-
cendie du corps de personnes quelconques, on ajoute un degre ; ce n’est plus au degre de
parente que I’augmentation est proportionnelle.

Si des parents de rang preeminent ou plus ages sont coupables de ces faits envers les cen-
dres de parents d’un rang inferieur ou plus jeunes depuis le cinquieme degre, dans cbaque cas
la peine fixee quand il s’agit de personnes quelconques diminue proportionnellement d’un
degre. Ainsi, si le feu a atteint les cercueils, s’il s’agit d’un parent du cinquieme degre, la
peine est de soixante-dix coups de trircrng et d’un an et demi de travail penible ; s’il s’agit
d’un parent de quatrieme degre, la peine est de soixante coups de tru-o ng et d’un an de travail
penible ; si le parent est du troisieme degre, la peine est de cent coups de tru-ong et s’il s’agit
d''un parent du second degre, la peine est de quatre-vingt-dix coups de trirong. Si le feu a
atteint le corps, s’il s’agit d’un parent du cinquieme degre, la peine est de quatre-vingt-dix
coups de trirong et de deux ans et demi de travail penible ; s’il s’agit d’un parent du quatrieme
degre la peine est de quatre-vingts coups de trirong et de deux ans de travail penible ; s’il
s’agit d’un parent du troisieme degre, la peine est de soixante-dix coups de trirong et d’un an
et demi de travail penible ; enfin s’il s’agit d’un parent du second degre, la peine est de soi-
xante coups de tru-ong et d’un an de travail penible.

Quand aux enfants et petits-enfants coupables de ces faits envers les cendres de leur aieui,
de leur aieule, de leur pere, ou de leur mere ou bien aux esclaves et gens loues a gages qui
en sont coupables envers les cendres du chef de leur famille, le sentiment qu’ils doivent avoir
pour les defunts est le respect du aux parents, la condition des morts est tres elevee par rap-
port aux coupables; les dites tombes doivent etre pour ces derniers I’objet d’line respectueuse
attention ; or, en convoitant de s’emparer de betes sauvages, ils sont cause que le feu con-
sume les cercueils et les resles qu’ils contenaient; la faute de manque de piete filiale et de
manque de respect est considerable et c’est pourquoi, s’ils n’ont fait qu’enfumer les aniniaux,
les coupables sont, pour ce fait seul, punis de cent coups de trirong ; si le feu a atteint les
cercueils, il sont punis de cent coups de tru-ong et de trois ans de travail penible ; enfin, si le
feu a atteint les corps, ils sont punis de la strangulation.

La loi cite seulement le fait d’enfumer les betes puantes, elle (irend un exemple pour
montrer la regie, — Si une personne aplanit et fait disparaitre les tumulus et tombes d’aulrui

17.', 'ocr', 'review', false),
(297, '260', 'https://archive.org/download/lerituelfunerair00dumo/page/n297.jpg', '260

REVUE INDO-CHINOISE

pour ronvertir le terrain en rizieres et en jardins, et (ju’ellele laboure et le plante, la peine
edictee est de cent coups de trironp'', et il est ordonne a cette personne coupable de remettre
les clioses dans leiir etat priniitif.

I.’inliuniation clandesline dans le terrain de sepulture d’autrui est punie de quatre-vinq-ts
coups de truo-ng; le tribunal lixe un delai dans le((uel la tombe doit etre transferee ailleurs.

Dans ces deux cas indistinctenient, le fait constitue une injure relativement aux tumulus et
tondtes, et c’est pour celii i|u’ils sont inscrits dans la loi sur les violations de sepultures. Mais s’il
s''agit de niveler ou d’a|)lanir, il est dit que c’est pour convertir le terrain en rizieres et en jar-
dins; done, il n’est question (jue dc la destruclion de la partie de la tombe qui depasse le sol ;
s’il s’agit d’inbnmalion clandestine, il est dit que c’est dans le terrain de sepulture; done, il n’est
question que du cas ou la nouvelle tombe a ete creusee a cote de la place oii reposent les anciens
cercueils il ne pent y avoir aucun doute a cet egard et c’est pourquoi la peine ne depasse pas
celle du tru o ng. — Si dans les limites du territoire, il se trouve un cadavre sans maitre, les chefs du
village et les voisins du lieu doivent de suite rendre compte au magistrat competent, pour qu’il
procede aux rechercbes et constatations legates, pour qu’il donne avis pour faire reclamer le
cadavre et qu’il reconnaisse (pielles out ete les causes de la mort. L’enterrement de ces restes
est siibordonne aux decisions du tribunal, et ils ne doivent pas agir de leur propre autorite et
sans controle.

Si done, dans les limites de leur territoire, il se ti''ouve un cadavre et qu’ils ne rendent pas
compte au tribunal pour qu’il soit statue sur le cas, si de leur propre autorite ils transportent le
cadavre dans un autre lieu, ou s’ils I''enterrent sans aucune formalite, ils sont egalenient punis de
(|natre-vingts coups de tru-ong. Si, de ce qu’ils ont transporte le cadavre dans un autre lieu ou
de ce ((u''ils I’ont enterre sans precautions, il resulte (jue ce cadavre est perdu, enleve ou dis-
paru, de telle fayon (|u’on ne puisse plus le retrouver et faire les rechercbes necessaires, la peine
est de cent coups de tru oaig. S’il en est resulte que le cadavre a ete deteriore et n’est plus en-
tier, ou (pi’il a ete jete a I’eau et entraine par le courant, la peine est de soixante coups de
tru o ng, et d’un an de travail penible. S’il a ete jete mais n’est pas perdu, ou si les cheveux ont
seulement ete coupes, ou si le corps a repu des blessures, dans chaque cas, la peine est dimi-
nuee d’un degre et est de cent coups de tru-o-ng.

Tout ce qui precede, se rapporte aux peines encourues par les chefs de village et les voisins
et au cas ou la perte ou la disparition, la destruclion el I’abandon du cadavre resultent de ce
que ces chefs de village et voisins ont, de leur propre autorite, transporte ou enterre le cada-
vre. L’expression « .^’il en est resulte », se rapporte au texte qui suit et veut dire que la peine
incombe a la })ersonne qui est la cause du fait. S’il en est resulte que quelqu’un s’est, clandes-
tinement, empare des habits trouves sur le cadavre, on prononce la peine en tenant compte du
produil illicite et en se conformant a la loi sur le vol furtif ; le coupable est dispense de la mar-
que. On ne distingue pas entre les chefs de village, voisins ou autres personnes, c’est celui qui
a conimis le vol qui est passible de la peine.

DECRETS

I. — S’il s’agit de violation et de destruction des tumulus ou tombes des parents du sou-
verain, ou des hauls dignitaires portant les litres de roi ou de cong, ou des femmes ayant droit
au litre de phu nhon, et lorsqu’il y aura ouverture des cercueils exterieur et interieur de fayon
a exposer le corps a la vue, le principal coupable sera puni de la decapitation avec execution
et les co-auteurs, tous, de la stragulation avec execution. Si les coupables ont seulement regarde
le cercueil, le principal coupable sera puni de la strangulation avec execution et les co-auteurs
tous, de la strangulation (avec sursis). S’ils ne sont pas parvenus jusqu’au cercueil, le prin-
cipal coupable sera puni de la strangulation (avec sursis) et les co-auteurs seront envoyes a', 'ocr', 'review', false),
(298, '261', 'https://archive.org/download/lerituelfunerair00dumo/page/n298.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

261

tie I''fontiere eloignee. S’il s’agit de destruction ou de violation des tonibes des Empereurs et
Rois des anciennes dynasties, ou des tumulus et tombes d’anciens sujets renornmes par leur
sagesse, ou enlin des tombeaux des princes des anciennes dynasties, les coupables seront tou-
jours juges et punis selon le present decret. 1,’argent etl’or tjui auront peu etre extraits dans
ces fouilles seront reniis au gouverneur de la province qui ordonnera au I''onctionnaire du lieu
de faire remettre ces tombes en etat. I,es pierres precieuses des ceintures, les perles et autres
objets precieux seront d’ailleurs reniis et replaces dans les tombes.

II. — Tous esclaves, ou personnes salaries ou loues qui auront detruil et creuse la tonibe
du chef de la famille, lorsque I’action, deja commencee, ne sera pas allee jusqu''a mettre le
cercueil en vue, seront punis, le principal roupable de la strangulation (avec sursis) et les
co-auteurs, de I’envoi en servitude militaire a une frontiere rapprocliee. Si les cercueils, exle-
rieur ou interieurs out ete mis en vue, le principal coupable sera puni de la strangulation avec
execution et les co-auteurs de la strangulation (avec sursis). Si les cercueils, exterieur et inte-
rieur out ete ouverts et le cadavre expose a la vue, le princi[ial coupable sera puni de la
decapitation avec execution et les co-auteurs de la decapitation avec sursis. Si le cadavre a ete
profane, deteriore, jete et les cendres dispersees on ne distinguera ni principal coupable ni
co-auteurs, _ et tous seront punis de la decapitation avec execution. Les enfants et petits-
enfants coupables des memes faits seroni toujours punis selon le present decret.

III. - I .ors(|ue quelqu’un, convoitant i’enqilacement favorable de la sepiiture d’autrui, aui’a
clandestinement enleve des tombes tres anciennes qui s’y trouvaient, si les enfants et petits-
enfants portent plainte et revelent le fait et qu’il soil prouve par des temoignages certains, les
destructeurs coupables de cette suppression clandestine seront condamnes a la strangulation
avec sursis, d’apres la loi relative au cas ou les cercueils out ete ouverts et les cadavres
exposes a la vue. Si ceux qui portent plainte ne sont pas des descendants, et que de plus il n’y
ait pas reellement des preuves certaines etablissant qu’il y avait precedemment en ce lieu
d’anciennes tombes de personnes decedees depuis longtemps, si c’est uniquement parcequ’il
s’y trouve quebiue eminence ou gibbosite du sol, et que, voyant quelqu’un y faire une tomhe,
ils declarent <pie ce sont les tumulus ou tombes de leurs ancetres eloignes, s’ils amenent des
gens sans aveu pour formuler I’accusation ou pour servir de temoins et faire arriver du inal a
des innocents, la verite reconoue, le princi|ial coupable sera condamne a cent coups de truoiig
et I’exil a trois mille lis, selon la loi relative au fait d’accuser calomnieusement une personne
d’un fait puni de mort, I’accuse calomnie n’ayant pas encore ete execute (art. 305) ; les co-
auteurs seront, chacun, punis selon la disposition relative aux co-auteurs d’une accusation
calomnieuse. S’il s’agit reellement des tombes des ancetres de ces accusateurs, si ces tombes
out ete violees par (|uelqu’un (pii y a clandestinement fait une tombe nouvelle et, (ju’a cause
de cela, les descendants des personnes dont les tombes ont d’abord ete violees prennent le
cercueil enterre clandestinement, apres avoir bouleverse et creuse cette nouvelle tombe, le
jettent et rabandonnent, elles seront punies de soixante coups de tuong, selon la loi relative
aux enfants ou i)etits-enfants dont le pere ou la mere, ou I’aieul ou I’aieule ont ete assassines,
iiui ne portent pas plainte devant les tribunaux, et qui tuent de leur propre autorite les cou-
pables. Si ceux (jui ont fait I’enterrement clandestin n’ont egalement commis aucun fait de
violation de sepultures et que leur faute ait seulement consiste a I’enterrer clandestinement a
cote des anciennes (ombes qui existaient dejii dans ce meme lieu, si dans cecas la famille a la-
quelle appartiennent ces annciennes tonibes a de sa propre autorite, viole et bouleverse les
nouvelles tombes, les personnes de cede famille coupables de ce dei’iiier fait seront [)unies
selon la loi relative a ceux (|ui trouvent un cadavre dans les liinites de leur terre, n’en rendent
pas compte a I’autorite et cliangent de leur propre autorite le cadavre de place. Si elles ont
jete ou deteriore le cadavre ou les ossements, elles seront punies selon la loi relative a ceux
qui trouvent un cadavre dans les limites de leur terre, cliangent ce cadavre de place, le dete-
riorent et le jettent.', 'ocr', 'review', false),
(299, '262', 'https://archive.org/download/lerituelfunerair00dumo/page/n299.jpg', '262

REVUE INDO-CHINOISE

S’il nes’agitpas d’un lerrain de sepulture maisseulement d’une terre, ou d’uneriziere.oud’un
jai''diii on autre eniplacenient (|uelcoti([ue dansleipiel (juelqu’un a enterre illicitement, et que le
proprietaire du funds ait, de sa propre autorite, renverse et creuse la tonibe, ouvert les cer-
eueils et expose les cadavres a la vue, ce propritaire sera d’ailleurs puni de la strangulation
selon la loi ; s’il n’a pas ouvert le cercueil et expose le cadavre a la vue, il sera, dans cliaque
cas, puni selon la loi relative au fait qu’il aura conimis, avec diminution de peine d’un degre.

Si les deux parties sont parentes entre elles, les personnes defuntes dont les cendres etaient
ilans les toinbes et les cercui''ils violes et ouverts etaient, de leur vivant des parents des cou-
pables a un degre fixe par les regies sur les veteinents de deuil ; dans chaque cas ces derniers
seront punis selon les prescriptions de la loi, basees sur le degre deparente deduit du vetement
porte pour le deuil.

IV. — Sauf les cas on quebju''un aura sans motifs, creuse une tombe ou bride un cerceuil ou
un cadavre deja enterre, cas dans lesquels le coupable sera d’ailleurs puni selon les decrets, si,
au sujet d’une discussion relative a un enterrement, quelqu’un empecbe un enterrement, ouvre
le cercueil, cbange de place les nriteriaux des constructions elevees, les cache et les fait
disparaitre, ou fait un enterrement en usurpant sur les droits d’autrui, le coupable sera
encore puni selon la loi relative ii I’ouverture des cercueils de fapon a exposer le cadavre a la
vue, ou a la loi relative aux lacerations et destructions de cadavres. Si quelqu’un a pris pretexte
d’un enterrement clandeslin, fait par autrui, ou si, voyant preparer I’accumulation de la terre
[)oui- faire un monticule destine a I’etablissement d’une tombe, il pretend faussement que c’est
un lieu qu’il a lui-meme prepare pour y etablir une tombe, et qu’il soit reconnu que le cou-
pable a employe la force pour y faire un enterrement en usurpant sur les droits d’autrui, il
sera puni selon la loi relative a I’usurpation des lieux forains appartenant soit a I’Etat, soit a
des particuliers (art. 90). S’il est verilie que le coupable a fait I’enterrement privement et clan-
destinement, il sera puni selon la loi relative a ceux (|ui enterrent clandestinement dans un
terrain de sepulture appartenant ii autrui. Si le coupable a commis quelque faute ou enipie-
tement relativement aux tombes d’autrui, il sera puni selon la loi relative ii la violation et au
creusement des tumulus ou des tombes d’autrui. S’il est etabli que c’est un maitre en I’art de
cboisir les lieux propices de sepulture qui lui a conseille de commettre ces fails, on saisira le
coupable (jui lui aura donne ce conseil et il sera egalement juge et puni selon la loi relative a
ceux qui, par fraude, excitent quelqu’un a enfreindre les regies et les lois (art. 331), et en dis-
tinguant selon les cas. Si le fonctionnaire du lieu cache ces fails et les tolere, ou les favorisc
en ne faisant pas reellement tous ses efforts pour reconnoitre la verite, il sera I’objet d’une
enquete et d’une decision, selon les reglements.

V. — Si une personae pen intelligente ou peu instruite, troublee par des craintes relatives a
la direction du vent regnant ordinairement ou a la direction du courant de I’eau par rapport a
une tombe deja etablie, arguant du pretexte qu’elle veut faire quelque operation, telle que cede
qui est appelee : « lavage des tendons », ou « exanien des tendons » viole et creuse les sepul-
tures de son pere ou de sa mere ou de parents de rang preeminent ou plus ages de I’un des
ciiK] degres de parente deja enterres, et cela, afin d’y faire des perquisitions etdes recherches
illicites sur les bons et les mauvais presages, elle sera egalement passible des peines portees
centre les fails de deterioration et d’abandon de cadavre selon le degre de la parente par
rapport a la personne dont les cendres sont violees. Ceux qui I’auront assiste dans ces « lavages »
et dans ces « examens » seront juges et punis d’apres les dispositions relatives aux co-auteurs.
Ceux qui, d’accord avec elle, auront cache et dissimule les fails seront punis de cent coups
de truong, selon la loi relative a ceux qui savent que quelqu’un complete de nuire a autrui,
([ui ne Ten empechent pas et (pii ne revelent pas immediatement le fait (art. 270). Si d’ailleurs
(juelqu’un, popsse par des motifs legitimes, transporte une sepulture et la change de place
selon les rites , d’apres la loi il n’est pas coupable.

VI. — Toiite personne coupable d’un fait d’enterrement clandestin, et sauf les cas ou elle', 'ocr', 'review', false),
(300, '263', 'https://archive.org/download/lerituelfunerair00dumo/page/n300.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

263

aurait commis quelque injure aux tumulus et tombes d’autrui, telle que violation ou suppres-
sion de tombe, creusenient d’une toinbe et ouverture d’un cerceuil de faeon a exposer le ca-
davre a la vue, cas dans lesquels elle serait d’ailleurs punie selon la loi et les decrets relatifs
au fait qu’elle aurait commis, lorsqu’il sera resulte de cet enterremei.t illicite que le proprie-
taire du terrain aura ensuite renverse et creuse la tombe, abandonne, jete ou delruil le ca-
davre, et sans distinguer s’il s’agit ou non des parents de rang preeminent ou plus ages ou de
parents de rang inferieur ou plus jeunes par rapport a la personne qui a fait renterrement
illicite, sera punie de cent coups de triro-ng et de I’exil a trois mille lis, selon la loi relative
a ceux (jui usurpent par violence un terrain forain appartenant a I’Etat ou a des particuliers
(art. 90). Si le fait a ete commis dans un terrain de sepulture possede par quelqu’im, ou bien
si c’est a cote et pres d''une tombe qu’elle a fait I’enterrement illicite, mais sans avoir encore
commis aucune injure envers les ancieimes tombes qui s’y trouvaient et, qu’ensuite, la tombe
illicitement etablie ait ete renversee et creusee, ou qu’elle ait soulTert telle autre injure de
la part du proprietaire du terrain, I’auteur de cet enterrement illicite sera puui de cent coups
de trirong et de trois ans de travail penible en diminuant d’uii degre la peine de I’exil, pro-
noncee par la loi relative a ceux qui usurpent par violence un lieu forain appartenant a I’Etat
ou a des particuliers. Si I’enterrement illicite a seulement eu lieu dans des rizieres, des jardins
ou lieux forains, de montagne, elle sera punie de quatre-vingl-dix coups de triroiig et de deux
ans et demi de travail penible, selon la loi relative a ceux qui usurpent par la violence un lieu
forain appartenant a I’Etat ou a des particuliers et en diminuant de deux degres la |)eine du
maximum de I’exil edictee par cette loi. D’ailleurs un delai d’un mois sera assigne aux parents
du coupablepour enlever et transporter la tombe ailleurs; si, ce delai passe, la tombe n’a pas
ete transportee, les parents du coupable seront aussitot mis a la caiigue pour servir d’exemple
et on attendra le jour ou la tombe aura ete transportee pour les remettre en liberte. Les
maitres en I’art de choisir les emplacements, ou les maitres en proces (|ui auront conseille cet
enterrement illicite et incite le coupable a le commettre, seront punis absolument comme le
coupable lui-meme.

Art. 14:2. — Des sepultures des empereurs et rois des axxiennes dyn.asties

II n''est pas permis de recueillir du bois de cbautfage, de labourer ou de cultiver, ni de faire
paitre des boeufs, moutons et autres animaux domestiques sur les tombeaux des Empereurs et
des Rois des dynasties de I’antiquite, ainsi que sur les tombes des anciens Saints, des anciens
sages, des sujets fideles et des leltres distingues (I’autorile du lieu doit les surveiller el les
garder) ; ceux qui auront contrevenu a ces dispositions seront punis de ([ualre-vingts coups de
Iruong.

Art. 142. — Des inhum.ations

(Dour les fonctionnaires comme pour les liommes du peuple I’inhumation doit avoir lieu dans
les trois mois).

Toutes les fois qu’une famille est en deuil (d’un parent de rang preeminent ou inferieur),
elle doit absolument proceder a I’inhumation selon (les delais fixes par) les regies rituelles.
Ceux qui seront troubles par les signes du vent et de I’eau ou bien qui invoipieront des pre-
textes pour suspendre le transport de la biere a la fosse et ((ui, pendant des annees, expo-
seront le cercueil dans leur maison, sans I’inbumer, seront punis de quatre-vingts coups de
triro-ng ; s’ils jettent ou detruisent le cadavre il y a d’ailleurs des lois speciales (art. 245).

Ceux qui, suivant les dernieres volontes exprimees par des parents de rang preeminent ou
plus ages, briileront leurs cadavres ou les jetteront a I’eau seront punis de cent coups de
tru-omg: s’ils ont agi suivant la volonte de parent de rang inferieur ou plus jeunes, la peine,
sera egalement diminuee de deux degres. Si les defunts sont morts ou ont ete lues dans des', 'ocr', 'review', false),
(301, '264', 'https://archive.org/download/lerituelfunerair00dumo/page/n301.jpg', '264

REVUE INDO-CHINOISE

regions tres eloignes et que leurs enfants ou petits-enfants, ne pouvant les ramener pour les
enterrer, bruleiit leurs restes, il leur sera permis d’agir selon leurs convenances. — Les fa-
milies qui sont en deuil observent le recueillement et I’abstinence, elles brulent des parfums
et font des libations ; si les personnes des deux sexes se reunissent en desordre (la gravite
consiste en ce que c’est) pour boire du vin et manger de la viande, le chef de faniille sera
puni de quatre-vingts coups de truccng ; les religieux bouddhistes ou de la secte de Dao seront
punis de la meme peine et remis a la condition ordinaire.

Comrnentaire. — Le deuil est soumis a certaines regies ritueiles ; I’inhumation a lieu dans
les delais determines. On ne distingue pas s’il s’agit des funerailles de parents de rang pre-
eminent ou plus ages — , ou de parents de rang inferieur ou plus jeunes ; on doit absolument
proceder a rinlmmation selon les rites et les epoques lixees. — Geux qui sont troubles par des
dires au sujet de signes fastes ou nefastes relativement au choix du lieu de la sepulture, ou qui,
faussement, invo([uent d’autres motifs comme excuses et suspendant le transport du cercueil
au repos, qui le conservent dans la maison pendant longternps sans I’enterrer, outre qu’ils
contreviennent aux rites etaux institutions de I’Etat, ils exposent encore le rnort aux vicissitudes
terrestres, et c’est pourquoi le fait est puni de quatre-vingts coups de truong. Bri''der le ca-
davre oulejeter a I’eau, c’est exactement le detruire ou le jeter (art 245); bien que le defunt
en ait exprime la volonte, on doit se conformer aux prescriptions des regies ritueiles et on ne
doit pas suivre nn ordre deregie. Si, pour suivre les dernieres instructions exprimees par le
mourant, des parents de rang inferieur ou plus jeunes brulent ou jettent le cadavre d’un parent
de rang preeminent ou plus age, ils sont punis de cent coups de trirong ; si des parents plus
ages ou de rang preeminent bi ident oujettent le cadavre d’un parent de rang inferieur ou plus
jeunes, la peine est egalement diminuee de deux degres et devient celle de quatre-vingts coups
detruo''iig. Si I’aieul, I’aieule, le pere ou la mere sont morts ou ontete tues dans une region
eloignee et que les enfants ou petits-enfants, n’ayant pas le moyen de ramener le cercueil pour
I’enterrer chez eux, se conforment aux necessitesdes circonstances et le bnilentpour rapporter
avec eux les os et les cendres, le fait resulte d’une necessite a laquelle ils n’ont pu se sous-
traire, aussi leur est-il permis de se conformer a leur propre convenance. Uu moment oii il en
est ainsi lorsqu’il s’agit de I’iu-tion des enfants et petits-enfants par rapport aux ai''euls et aux
pere et mere, il en resulte evidemment qu’il n’est pas necessaire de dire qu’il en est de meme
lorsqu’il s’agit de parents plus ages ou de rang preeminent par rapport a des parents plus
jeunes ou de degre inferieur. — L’enq)loi des religieux bouddhistes ou de la secte du Dao par
les families en deuil, pour |irati({uer la penitence, I’abstinence, ou repandre des libations, n’est
certainementpas defendu ; mais, s’il resulte de ces ceremonies que les personnes des deux sexes
se reunissent en desordre, au lieu de boire le vin et de manger la viande a part, et agissent
sans circonspection et sans i-etenue, la faute est au chef de la famille et la peine est de cent
coups de tru-qng ; les religieux Imuddliistes et de la secte de Dao sont punis de la meme peine
et sont remis a condition ordinaire.

DECr.ET

1. — Dans tons les actes relatifs aux enterrements qui out lieu dans les families ou people,
toutes les fois iju’il y aura des reunions dans lesquelles on introduira des divertissements ou
bien des deguisements pour des representations iheatrales, ou si on emploie des inslrumenls
a cordes, des ilutes ou clialumeaux pour se livrer au chant et a des ceremonies bouddhiques,
le fonctionnaire local s’yopposera severement. Ceux qui auront conlrevenu a cette disposition
seront punis selon la loi relative a ceux qui contreviennent a une decision souveraine.', 'ocr', 'review', false),
(302, '265', 'https://archive.org/download/lerituelfunerair00dumo/page/n302.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

265

LES ENFERS DES CHINOIS

I.es seize eliiges d’enl''er ou I''on passe soul: |o He cha ti yo (I’enl''er du sable noir). Liii vent
cliaud souftle sur du sable noir ; il le rend brulant, le porte sur la peau et les os des coupables,
qui sont brules en eprouvant des douleurs affreuses. Quand ils ont longtemps soulfert de la
sorte, ils passent dans I’enfer suivant.

2'''' Fey clii ti yo — Des boules de fer qui se remplissent d’excrements brulanls s''elaucent
en avant et pressent les coupables qui sont forces de les embrasser. Elies les brulent au corps
etaux mains. Ils sont ensuite forces de les rnettre dans leur bouche et de les avaler : et, depuis
le gosier jusqu’au ventre, il n’y a rien qu’elles ne brfilent en passant. Des insectes a bee de fer
leur piquent la chair et penetrent jusqu’aux os.

3® Thi liny ti yo. — I.es ministres de cet enter etendent les coupables sur du fer chaud,
et les y fixent avec des clous en leur clouantles mains, les pieds et tout le tour du corps aver
cinq cents clous.

4o Kio ti yo (enfer de la faim). — Les demons versent dans la bouebe des coupables du
cuivre fondu qui, du gosier, descend jusque dans le ventre, et cause partout ou il passe des
douleurs intolerables.

5o Ko ti yo (enfer de la soif). — Les ministres de I’enfer prennent des boules de fer cliaud,
les mettent dans la bouche des coupables, et leur brulent les levres et la langue.

Ro Toung ho ti yo. — Les coupables sont jeles dans des chaudieres ou ils bouillent el oii
leurs corps montent, descendent et tournoient, jusqu’a ce qu’ils soient detruits.

"o To toung ho ti yo. — Les ministres de I’enfer plongent les coupables dans des chau-
dieres, les briilent et les delruisent, puis les prennent avec des crocs de fer pour les jeter
dans d’autres chaudieres.

So Chi mo ti go. — Les coupables sont places sur une grosse pierre chaude ; d’aulres
pierres briilantes leurs tiennent les pieds et les mains etendus, leur ecrasent le corps, reduisent
leurs os et leur chair en bouillie.

9o Noung houei ti yo. — On baigne les coupables dans le sang et le pus ; on leur en
inonde le corps, les membres, la tete, la face, qui sont ainsi tout consumes, et on leur en fail
avaler.

IRo Liang ho ti yo. — Dans cet enfer, il y a de grand feux ; les coupables doivent prendre
un boisseau de fer pour mesurer le feu, ce qui leur brule le corps. La douleur de la brulure
leur arrache des soupirs et de grands cris.

1 lo Houei ho ti yo. — Un fleuve de cendres, qui a 500 yeou yun de long et autant de large,
exhale des vapeurs pestilentielles; ses dots se cho(juent et se poussent avec un bruit efiroyable.
Du haul en bas, il y a des pointes de fer ; sur le rivage, il y a des forets d’epees ; les branches,
les feuilles, les fruits et les lleurs, sont autant d’epees. Les coupables sont entraines par le
courant; soil qu’ils montent, qu’ils descendent, qu’ils restent ala surface des dots ou qu’ils
s’enfoncent, les pointes de fer leur piquent le corps et penetrent au dedans comme au dehors,
en leur causant dix mille douleurs. S’ils sortent du deuve et viennent sur le bord, le tranchant
des epees les blesse, puis des pantberes et des loups mangent leur chair vivante. Ds courenl
pour monter sur les arbres a epees, mais les lames dirigees vers le bas tombent sur eux ; cedes
qui sont vers le haul leur coupent les mains. S’iis s’appuient sur leurs pieds, ils ont la peau el
la chair qui tombent par terre taidees en pieces ; leurs nerfs et leurs veines se tiennent. Il y a
un oiseau a bee de fer qui leur pique la tete et leur mange la cervede. Us rentrent alors dans
le deuve de cendres et suivent le courant; mais en descendant, les pointes de fer leur piquent
le corps, leur decliirent la peau et la chair. 11 en sort du pus et du sang et il ne reste que
les os tous blancs qui surnagent a la surface. Alors il souftle un vent froid qui les ressuscite,
et ils passent dans I’enfer des boules de fer.', 'ocr', 'review', false),
(303, '266', 'https://archive.org/download/lerituelfunerair00dumo/page/n303.jpg', '266

REVUE INDO-CHINOISE

12o Thi ouan ti yo. — Les coupables sent obliges de tenir des boules de fer ardent. Leurs
pieds et leurs mains sont detruits; leur corps est deliout conime enflamme.

13“ Yii foil ti yo. — Les ministres de I’enfer etendent ies coupables sur du fer ebaud et,
avec des baches de fer ebaud, ils leur coupent les mains et les pieds, les oreilles, le nei!, les
membres en leur faisant endurer des douleurs inouies.

14“ Tchoy lang ti yo. — Des pantberes et des loups effroyables mordent et decbirenl les
coupables. I.a chair tombe, les os sont entames, le pus et le sang coulent en riviere.

15“ K/iian tchon ti yo — Un vent violent agite les feuilles de I’arbre aux epees, (|ui
tombent sur le corps des coupables : leur tete, leur figure, tous leurs membres sont blesses el
deebires. Un oiseau a bee de fer leur creve les deux yeux.

15“ Han piny ti yo. — Un grand vent froid souffle sur le corps des coupables et raiditleur
corps; la gelee attaipie leur peau et leurs os, et les fait tomber. La douleur leur arrache des
cris. Or, apres que la vie est fmie, tous les etres vivants qui out commis de mauvaises actions
tombent dans ces differents enfers.

Ue ne sont lii encore (|ue les seize petits enters. Les noms de huit enfers bridants et des
buil enfers glaces qui sont les grands enfers, expriment egalement le genre de supplice auquel
les coupables sont condamnes. Les huit enfers ebauds sont ;

1“ Siang ti yo. - Dans cet enter, il vient aux vivants des ongles de fer longs et pointus.
Les yeux irrites, le coeur plein de colere et de pensees de baine, ils s’arracbent les uns aux
autres la chair qui tombe; ils la deebirent et la broient d’une maniere cruelle. Ils pensent
etre deja morts ; mais un vent froid souffle sur eux, leur peau et leur chair renaissent et ils se
relevent ressuscites. Dans le Clie louen cet enfer est aussi nomme Teng ho ti yo (des ressus-
cites).

He ching ti yo. — Les demons tiennent les coupables avec des chainesde fer briilantes,
et ensuite ils leur coupent la tete ou les scient. Des ebaines ardentes serrent leur corps, brulent
leur peau, penetrent leur chair, calcinent leurs os dont ils font cooler la moelle en leur causant
mille douleurs; e’est pourquoi on le nomme enfer des ebaines noires.

3° Tony ya ti yo. — Get enfer se nomme aussi Tchoung ho. Dans cet enfer, il y a de
grandes montagnes de pierre ; elles s’affaissent d''elles-memes sur les coupables dont le corps>
''es os et la chair sont mis en morceaux et reduits en bouillie ; e’est pourquoi on le nomme
« enfer des montagnes comprimees ».

4“ Kiao ouen ti yo. — On jette les coupables dans de grandes ebaudieres, ou ils bouillent
en soutfrant borriblernent et poussant de grands cris.

5“ Ta kiao ouen ti yo. — Quand les demons ont ainsi fait bouillir les coupables, un vent
souffle et ils sont ressuscites ; on les met alors dans des fourneaux oii ils rotissetU et souffrent
des douleurs si cruelles, qu’ils poussent des cris effroyables ; voila pourquoi on I’appelle ainsi.

6“ Tcliao tchy li yo. — Les murs en sont de fer. Le feu qu’on y allume produit des tour-
billons de flammes qui consument les coupables au dedans et au dehors, brulent leur peau et
leur chair, et en les rotissant leur causent dix mille douleurs ; e’est pourquoi on I’appelle ainsi.

7“ Ta tchao tchy ti yo. — Les murs de fer que la llamme a rougis en dedans et en
dehors briilent les coupables. 11 y a la des fosses qui sont remplies de feu et fie flammes, et
sur les deux bords de ces fosses sont des montagnes toutes de feu. On saisit les coupables
avec des fourches de fer, et on les presente a ce feu. Leur chair est rotie, et ils souffrent
dix mille douleurs; e’est pourquoi on le nomme ainsi.

8“ Ou kian ti yo. — Les coupables, parvenus a cet enfer, souffrent sans cesse et sans
aucun repos, e’est le plus terrible de tous les enfers. L’apparence (le corps) y est sans inter-
ruption; les coupables y naissent et meurent ; quand ils sont morts, ils renaissent ; leur corps
n’eprouve pas d’interruption ; e’est pourquoi on le nomme ainsi.

Les huit enfers froids sont: 1“ L’enfer ’0 feou to ou ’0 poii to (en Sanscrit arbouda).
Ce mot Sanscrit signifie rides, parce que les coupables, par le froid auquel leur peau et leur
chair sont soumises, ont des rides et des ger^ures.', 'ocr', 'review', false),
(304, '267', 'https://archive.org/download/lerituelfunerair00dumo/page/n304.jpg', 'RITUEL FUNERAIRE DES ANNAMITES

267

2o L’enfer iVy lay feou to ou Ny tseu pou to (en Sanscrit Nirarbouda). Ce mot Sanscrit
signifie ger^ure ou dechirure, parce queles coupables exposes aufroideprouvent des ger^ures.

3° L’enfer 0 tcha tcha ou Ho ho. Ces mots ne sontpas traduits. Les coupables, a cause du
froid extreme, ne peuverit remuer les levres ; seulement avec leur langue ils font ce bruit.

lo L’enfer 0 po po ou Hiao hiao po. — Les coupables, a cause de I’exces du froid ne
peuvent remuer la langue, et seulement ce son se produit entre leurs levres.

5“ L’enfer Heou heou. — Les coupables, a cause de I’exces du froid, ne peuvent remuer ni
es levres, ni la langue ; mais fair, en passant dans le gosier, produit ce son.

Go L’enfer Yo po lo (en sanserif Utpala) ou Ming po lo. Ce mot sanserif signifie nenuphar
bleu, parce que les coupables, a cause de I’exces du froid, ont la peau et la chair epanouies
comme cette fleur.

7o L’enfer Po teou mo ou Po thi‘ mo (en Sanscrit Padma, et en pali Paduma). Ce mot
Sanscrit signifie nenuphar rouge, parce que les coupables a cause de I’exces du froid, ont la
chair plissee et de la couleur de cette fleur.

8o L’enfer Fen to ly (en sanserif PundarTka). Ce mot Sanscrit signifie nenuphar blanc,
parce que les coupables, a cause de I’exces du froid, voient leur chair se detacher et tomber.
et que leurs os, mis a nu, sont comme cette fleur. On le nomme aussi Ma ha po the mo (Maha-
padma), le grand nenuphar rouge. La peau et la chair sont entr’ouvei''tes et semblables a
cette fleur. — C. L.

La division des enters est presentee d’une maniere un peu differente par les Bouddhistes de
Ceylan. 11s admettent huit principaux enters connus sous le nom de Naraka ou Niraya,
(B. Clough’s Singh. Diction. Vo Niraya. II pt. 326). .\utour de chacun de ces huit enters
sont places quatre autres plus petits; la somme totale de ces lieux de chatiments’eleve ainsi a
quarante. Dans le Dharmapradipika ou le Flambeau de la loi, ouvrageecrit ensinghalais entre-
mele de citations d’anciens textes sanserifs et palis, on trouve un distique sanserif dans lequel
sont resumes les noms des huit enters principaux (fol. gu. Vo): Sanijivani Ivalasiitratn ca
Samghato Rauravas tatha, Maharauravatapakhya, Prahipavicinamakah. Ces huit enters (men-
tionnnes dans Manou, IV, 88, 89) se nomment .\.sta mahuniirakah (1).

(1) Note d''Emile Burnouf sur le chap. XXXll du Foe Koue l\i, op. cit.', 'ocr', 'review', false),
(305, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n305.jpg', '', 'ocr', 'review', false),
(306, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n306.jpg', 'INDEX', 'ocr', 'review', false),
(307, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n307.jpg', '', 'ocr', 'review', false),
(308, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n308.jpg', 'INDEX EXPLIGATIF

DES MOTS SANSCRITS

A

Abhasvara. — Un dieii de la lumiere. 15.

jVciita mah.4narakah. — Les huit Enfers des Bouddhisles de Qeylan. ''SGT.
Amitarha. — Souverain dii Paradis de I’Ouest, conceplion eschatologiqne
propagee par I’Ecole dite du Lotus. Les Annamites I’appel-
lenl A-di-da. 21, 41, 154, 223.

Amogha. — On Amoghavadjra. Moine dii Nord de I’lnde, grand introduclenr
et traducteur, en Chine, de livres sancrits. 33.

Anitya. — Impermanence de toute existence, un des trois axiomes elemen-
taires. En annamite, Vo-thic’&ng. 16.

Apar.ygodana. — Un des grands continents de la cosmologie bouddiqne. 193.
Amritodana RADJA. — Le wides aliments de longevite: onclede S’akyamuni. 15.
As’oka. — Roi de I’lnde, protecteur du Bouddhisme et grand constructeur de
Stupas.

As’oka, qui signifie sans soiicis, est aussi un nom d’arbre, le
Jonesia as'' oka, a I’ombre duquel naquit S’akyamuni. 91.
Asura. — Les plus puissants des demons, ennemis des Devas. 18, 151 .
As’vapati. — Le roi des chevaux, gouvernele Nord du Djambudvipa. 193.
Avadana qataka. — La centaine d’avaddnas, collection de recits appartenant
au genre litteraire Avadana, (legendes, actions heroi-
ques). 152.

Avalokites’vara. ~ Le Souverain qui voit tout. — Divinite masculine aux

Indes, devenue feminine en Chine ; c’est, au Tonkin,
la deesse Quan-am, qui presente sous le meme nom
des personnalites differentes. 8, 21, 4). 43.

Avitchi. — Enfer ininterrompu : le dernier des hiiit enfers chauds, les Annamites
Pappellenl A-Ti.

t

B

Bayana. — Ancienne ville capitale d’un royaume du Bokhara, aujourd’hui Ba-
myan. 51 .

Bhadrakalpa. — Le Kalpa des Sages ; nom de la periode cosmologique actuelle,
ainsi nommee pareeque mille Bouddhas doivent apparaitre
pendant sa duree : On en a deja vu quatre. 7,', 'ocr', 'review', false),
(309, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n309.jpg', 'CCLXXII

BiiAGAVAT. — Le Yertueux : qualificatif donne a tous les Bouddhas. 152.

Boom. — o;i Sambodhi : La qualile par laquelle on devient un Bouddha. Les
Annamites disent Bd-de. 11, 41.

BnAiiMA. — Le pere de tous les etres vivants: la premiere personne de la Iri-
murti brahmanique, place par les bouddhisles a un rang inferieur.
Considere aujourd’hiii coinme un simple dat de saintete que de-
passent les Bouddhas. oi, 41 42.

BitAijMADATTA. — Signifie doii de Brahma. Qualificatif devenu le nom propre
d’un roi de Kayakubdja (Canoje), et d’un roi de Varanasi
(Benares), peie de Kas’yapa. 7.

BunniiA. — (Bouddha). Qualificatif de celiii qui, atteignanl le plus haut degre
de saintete, enlre dans le Nirvana. On designe plus particuliere-
ment ainsi la premiere personne du Triratna, on triade boud-
(Ibique. 1, 7, 21, 41, 154.

D

Dana. — La C/ma7c. La premiere des six vertus Iheologales, on sixmoijeris
de passer sur I’autre 7dve, c''esl-i\-d\re d’arriver an Nirvana. 81.

Deva. — Esprits du Ciel; designation generate des dieux du Brahmanisme, et
de tous les habitants du Ciel brahmanique, aptes a la me-
tempsycose. 1, 151.

Devadatta. — (Signifie don des devas). Nom propre d’un oncle et enneini
de Sakyamuni. 150.

Dharani. — (On Mantra). Formule mystique de priere en Sanscrit. Les Anna-
mites qui les prononcent sans les comprendre ou les trans’
crivent en chinois sur des amulettes les appellent 11,

22, 27.

Dharma. — La loi bouddhiqiie, le canon, les principes religieux. C’est la
religion personnifiee dans la seconde personne du Triratna ou
triade bouddhiqiie. 21 , 41, 154.

Dharmapradipik.a. — Flambeau de la Loi. Ouvrage ecrit en singhalais, entre-
mele de citations d’anciens textes sanscriis et palis.
(Note de Burnouf). 267.

Dharmatchakra. — Laivue de la Loi, embleme du Bouddhisme representant
le symbole des transmigrations.

Dharmavarti. — Femme de Brahmadatta, mere de Kas’yapa Buddha. 7.

Dhyana. — Contemplation, concentration de la pensee, meditation. Une des
six vertus theologales. 1 5, 81 .

Djambudvipa. — (Djamboudwipa). Un des quatre continents de notre Univers,
il _est de forme triangulaire, 155, 103.', 'ocr', 'review', false),
(310, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n310.jpg', '— CCLXXIII

G

Gadjapati. — Le roi des Elephants ; gouverne le Sud du Djambudvipa. 193.
Gati. — Les .six degres on conditions de I’existence ; les Annamites les appellent
luc dm. 151.

H

Hinayana. — La ''petite translation. G’est-a-dire la plus simple methode de
saint. Forme primitive du dogme bouddhique, la premiere
des trois phases de developpement de la religion (Triyana).
C’est en quelque sorte une ecole^ ou un systeme de philoso-
phie religieuse. I^Q.

I

Indra. — Dieu populaire du Brahmanisme adopte par le Bouddhisme comme
representant du pouvoir seculier, protecteur de I’Eglise, mais
inferieur a tons les saints Bouddhistes (Eitel). Les Annamites I’ap-
pellent TAten-de. 51, 54, 149, 183.

K

Kachaya. — Corruption. II y a cinq spheres de corruption. 192.

Kalasutra. — Un des huit enfers des Boudhistes. 267.

K.alodayin. — Norn d’un disciple de Sakyamuni. 9.

Kalpa. — Periode pendant laquelle un Univers est cree et detruit. Les An-
namites I’appellent Ki''ep. 152, 192, 204.

KanadSva. — Un religieux du Sud de I’lnde, disciple de Nagardjuna. (212-161
av. J. G.).

Kanakamuni. — Brahmane de la tamille Kas’yapa; un des Bouddas du kalpa
des sages. 7.

Kas’yapa-Buddha. — Brahmane de Benares ; Un des Bouddhas du kalpa des
sages. II etait fils de Brahmadatta et de Dharmavarti. 7.
Kchanti. — La patience ; une des six vertus theologales. 81 .

Krakutchanda. — Brahmane de Kchemavati, de la famille Kas’yapa ; le premier
des Bouddhas du kalpa des sages. 7.

Ksitigarbha. — Bodhisattva du Nord de I’lnde, Ires revere en Chine ; les
Annamites I’appellent Uia-tang. II a la haute direction des
regions infernales. 212.

Kumaradjiva. — Religieux, originaire de Kharachar, qui fut conduit comme
captif en Chine en 383 de notre ere, et qui y traduisit en
chinois un grand nombre d’ouvrages sanscrits. 13.

mtuel funiraire. 18', 'ocr', 'review', false),
(311, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n311.jpg', 'CCLXXIV

KuRUDviPA. — ou Uttarakuru. Le plus eleve de quatre continents de la cosmo-
logie bouddhique. 193.

Kuvera. — Une des formes de Vais’ravana^ dieu du Nord du Brahraanisme
moderne. II est represente au Tonkin par Tran-Vu ou Huyen-
Vu.

L

Lomntarika naraka. — Enfer des Pretas ou diables affamh. 151.

M

Magadha. — Royaume de I’lnde centrale, berceau du Bouddhisme.

Maharauravatapakhya. — Le cinquieme des huit enfers cbauds, ou 24 heures

ont une duree de 800 de nos annees. 267,

Mahasthana, ou Mahastiianaprapta. — La troisieme personne de la triade dite

Triratna, que les Annamites appellent
Tam bao, les trois Tresors. C’est un
bodbisattva dont le nom Annamite est
Bai c.hi^ 21 41 .

Mahayana. — La Grande translation. — La troisieme et derniere phase de
developpement du culte Bouddhique. Ecole religieuse fondee
par N%ardjuna. 41, 149.

Mahoraga. — Demons a forme de serpents. 51.

Maitreya. — Le Bouddha futur; Messie attendu des Bouddhistes 5.000 ans
apres Sakyamuni. Troisieme personnage d’une triade derivee
du Triratna. Les Annamites le nomment Ri-lac. 2l_, 41.

Manu. — (Manou). Legislateur religieux, personnage vedique, No^ Indou. On
lui attribue un code qui n’est que I’ensemble des lois des Manavas.
267.

Manuchya. — Homme ; une des six conditions de I’existence. 151,

Manura. — Patriarche Indou (165 de notre ere) qui vecut dans TOuest et dans
le Ferghana. II fut le disciple et le successeur (d’autres disent le
maitre) de Vasubandhu. 51.

Mara. — Le dieu des desirs, du peche et de la mort; on le represente avec
cent bras, et monte sur un elephant. G’est lui qui envoie ses filles
ou ses serviteurs pour tenter, seduire ou effrayer les saints sur la
terre. 150.

MARiTCHi. — Personnification de la lumiere, dans la mythologie Brahmanique.

Chez les Bouddhistes chinois, c’est la deesse de la lumiere et la
protectrice centre la guerre. Sa forme annamite est Chum-
de. 32.', 'ocr', 'review', false),
(312, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n312.jpg', 'CCLXXV

Maudgalyayana (ou Kolita). — Religieux doue d’un pouvoir magique par le-

quel il put voir Sakyamuni dans le Tuchita
et faire sa statue. II est surtout celebre,
chez les Annamites, sous le nom deMuc-lien,
pour etre alle delivrer sa mere des enters.
70, 212.

Maya. — La mere de Sakyamuni. 08.

Meru. — (Sumeru) Montagne centrale, axe de tout univers ; support du tiers
du ciel. Ses plus grands diametres sont au sommet et au point oii il
emerge de I’ocean, et son plus petit est au milieu. 12, 193.

N

Naga. — Etres doues de raison, superieurs a Thomme. Dans le Bouddhisme
chinois ce sont les serpents et les dragons. 15.

Nagar.adja. — Rois des Dragons ; titre de tout esprit superieur aquatique.

11 y a dans la mer 177 rois des dragons. Les Annamites les
appellent Long-vip&ng .

N.ag.yrdjuna. — Celebre religieux controversiste Indou, chef de I’Ecole de la
Grande translation ; initiateur de ladoclrine d’Amitabha. Le
plus grand philosophe desBouddhisles, tHaitconsiderecom-
me « un des quatre soleils qui eclairent le monde». Il vivait
deux siecles avant notre ere et mourut dans un monastere,
aupres de Kosala. La legende dit qu’il se decapita lui-
meme pour olfrir sa tMe a la simple requete du fds du
roi Sadvaha, 17.

Naraka. — (ou Niraya). Terme general pour designer les enters. 151, 262.
Narapati. — Le roi des Ilommes, qui gouverne I’Est du Djambudvipa. 193.
Nirvai^ia. — Le plus haut point de I’affinement spirituel. Etat de beatitude
supreme d’ou I’ame ne revient plus en transmigration.
11, 13, 81, 148, 153.

Nyhamatanha. — Sorte de Preta ; demon de la faim. 151.

P

Param.artita-samvauty-satya-nirdes’a-sutra. — Titre d’une traduction. 13.
Paramita, — Les six moyens de parvenir au Nirvana, ou les six vertus
theologales. 81.

Paranirmit.was’avartita. — Ciel special, demeure de Mara; le dernier des

six Devalokas. 150.

Prabhapala. — Une des incarnations de Sakyamuni. 7.

Pradakchii^ia. — Ceremonie religieuse, Brahmanique el Bouddhique, qui
consiste a tourner autour d’un autel ou d’un objet sacre
en lui presentant toujours le cote droit. 45, 78.

IH.', 'ocr', 'review', false),
(313, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n313.jpg', 'CCLXXVI —

Pradjna. — La Sagesse; la plus importante des six Paramita, ou vertus
theologales. 81.

Pramantha, — Instrument de bois en forme de drill dont la rotation rapide,
dans une ''cavite, produisait le feu sacre dans les ceremonies
vediques. 68.

Pratapa. — Un des huit enfers des Bouddhistes de Ceylan. 267.
Pratyeka-Buddha. — Ou Pratyeka Djina. Buddha pour Soi, qui se contente

de sa propre perfection sans travailler au salut du
monde. Une des trois translations ou voies conduisant
au Nirvana (Madhyamayana). 91.

Pr£ta. — Sorte de demon dont le ventre est enorme et la bouche microscopi-
que. 151,

PuRVAViDEHA. — Un des quatre grands contiments de chaque Univers, a BEst
du mont Meru. 193.

R

Ratnatraya. — (ou Triratna) La Trinite Bouddhiqne. 41.

Rig-V£da. — Collection d’hymnes religieux. La plus ancienne partie des livres
vMiques. 3.

Raurava. — Un des huit enfers des Bouddhistes de Ceylan. 267.

s

Saha. — (ou Sahaloka, ou Sahalokadhatu). La portion habitee de tout
Univers, comprenant tons les etres sujets a la transmigration;
elle est divisee en trois mondes (Trailokya) et gouvernee par
Brahma Sahampati. 42.

Sahampati. — (ou MahSbrahma Sahampati). Le seigneur du monde des
souffrances. C’est le titre de Brahma comme Souverain du
Sahalokadhatu. 42.

Sakyamuni. — Le quatrieme Bouddha du Kalpa des Sages. Sa vie est decrite
dans le Lalilavistara. 7, 21, 150.

Samadhi. — Etat extatique auquel ou parvient par la concentration et la
priere. 7.

Samantaprabhasa. — Nom sous lequel chacun des 500 Arhats renait comme
Bouddha. 9.

Sambhodhi. — (voy. Bodhi). 11.

Samdjiva. — Un des huit enfers des Bouddhistes de Ceylan. 267.

Saivigha. — L’eglise, I’assemblee des religieux. Le troisieme terme du Trirat-
na. 21, 41, 154.

Samghata. — Un des huit enfers des Bouddhistes de Ceylan. 267.

Saivisara. — L’Ocean dela naissanceet de la mort. La vie humaine consideree
dans I’ensemble de ses trartsmigra lions. 81.', 'ocr', 'review', false),
(314, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n314.jpg', '— ccLXxvn —

S’lKHiN. — (S’ikhi). Un des Bouddhas da precedent kalpa. 7.

SiLA. — La moralite; une des six vertus theologales. 81.

Siva. — (Shiva, ou Mahes’vara). Roi des Devas; divinite avec 8 bras et trois
yeux. Personnage de la Trimurti brahmaniqiie. 41-42.

S’ravaka. — Auditeur. Disciple de Sakyamuni au degre elementaire. 91.

Stupa. — Tour bouddhique renfermant des reliques. Pyramides funeraires,
tombeaux de religieux. 91.

SuKH.AVATi. — Le Paradis de I’Ouest; le Nirvana du communpeuple oii les ames
des justes altendent la reincarnation. II est gouverne par
Amitabha. 154.

Swastika. — (Svastika). Croix gammee : symbole esoterique du Bouddhisme. 68.

T

Tathagata. — Le plus haut litre d’un Bouddha. 7.

Tchakra. — Bisque, roue ; autrefois symbole de destruction, aujourd’hui
symbole de divine autorite. 192.

Tchakravartti radja. — Conquerant de tout ou partie d’un univers, dont le

symbole est la roue ; il est inferieur au Bouddha
qui emploie le disque de la loi religieuse pour
conquerir le monde. 192.

Tchandi. — Divinite Brahmanique que les Bouddhiste chinois identifient avec
Marichi. Les Annamites I’appellent Chuan-de. 32.

Tchandra. — (Tchandradeva). Dieu de la lune. 52.

Tchatrapati. — Le roi du Parasol precieux, qui gouverne I’Ouest du Djambud-
wipa. 193.

Tirisan. — L’animal ; un des six degres ou conditions de I’existence. 151.
Trikaya. — Trois corps ; c’est-a-dire les trois representations du Bouddha ; sa
statue, ses enseignements et son stupa. 41.

Triratna. — Voy. Ratnatraya. 21-31.

Tris’ ARANA. — Les trois refuges, formmle de foi. 41.

Trividya. — Les trois axiomes elementaires : Timpermanence, la misere et
I’irrealite. 16.

Tvachtar. — Nom de celui qui fabriquait I’arani ; charpentier sacre. 68.

V

Vadjra. — La massue de diamant, sceptre d’Indra ; sceptre rituel des pretres,
exorcistes et sorciers. 54.

Vadjrabodhi. — La sagesse du Vadjra; nom d’un Brahmane de Malaya qui
vivait au VIIR siecle.

Vadjrap.ainii. — Indra dans un de ses avatars. On donne aussi ce nom a une
divinite populaire protectrice des croyants Bouddhistes. 51 -54.
V.Ais’RAVAijiA. — Le Dieu des richesses du Brahmanisme ancien. 23.', 'ocr', 'review', false),
(315, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n315.jpg', 'COLXXVIIl

ViCHivu. — (Vishnou) 2epersonne de la trimourti Brahmaniqiie. Conservateur de
la creation. M-i''2.

ViMALANiRBiiASA. — Pure lumiere, degre d’extase 7.

Yimalaprabiia. — Pure lumiere el spleiideur, degre d’extase. C’est aussi le
nom d’un Houddha fabuleux. 7.

ViPAs’viN. — Uii des sept Bouddhas de I’anliquile. 7.

ViRYA. — L’energie dans les pratiques religieuses ; une des six verlus
theologales. 81.

Vis’vABiiu. — Le dernier des mille Bouddhas du dernier Kalpa. 7.

u

Uttarakuru. — Le continent qui sc trouve an Nord du mont Merou. 193.

Y

Yakciia. — Sorte de demons qui devorent les hommes et qui, lorsqu’ils traver-
sent I’espace, ressemblenl a des etoiles lilantes. 44, 54.

Yakcha kritya. — Sorte de demons qui ressemblenl aux Yakchas et ont la
puissance des krityas 44.

Yam A. — Le souverain des Enters 315.

Yodjana. — Mesure de distance. 158.

Yogatciiarya. — Systeme d’entrainement extatique; Ecole religieiise. 42, 54.', 'ocr', 'review', false),
(316, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n316.jpg', 'INDEX EXPLIGATIF

DES NOMS CHINOIS ET ANNAMITES

A

A-hang-nga. — Transcriplion chinoise d’un mot Sanscrit, qui serait le nom d’un
arriere-neveu du Bouddha (d’apres un texte de Tam-giao-
kinh. 13.

A-di-ba (ou A-ri-da). — Nom d’un Bouddha; transcription chinoise etpronon-
ciation annamite du mot Sanscrit : Amitabha. 21, 154, 223.

A-mat-ly be. — Prononciation annamite d’un titre sino-sanscrit qui signifie ;

le roi de VAmrita, ou des aliments d^immortalite. 15.
Am-bwng. — Formula chinoise indiqiiant deux forces antagonistes ; energies
creatrices. 57, 80, 97.

Ao-xo(m). — Vetement de dessous du grand deuil. 136.

Ao-th6ng-cau-b6n (dia-nguc). — Nom d’un enfer ou I’on est mordu par les

chiens. 179.

k-Ti (dia-nguc). — Transcription du Sanscrit avitchi, enfer ininterrompu; le
dernier des huit enfers chauds. 188.

A-tu-la. — Transcription du Sanscrit asura ; les plus puissants des demons.
18.

Au-lac. — Nom de I’Etat annamite anterieurement au IIP siecle avant notre
ere. 123.

B

Bac-bI-tuyen-cach (dia-nguc). — Nom d’un enfer ou I’on vous dechire la peau.

178.

Bac-bao. — La constellation de la Grande-Ourse. 75.

Bac-bIu. — Le Boisseau du Nord ; autre nom de la Grande-Ourse. 52, 64.
Bach-bia-bfo-ng. — Plante pharmaceutique. 25.

Bach-h6. — Le Tigre blanc; figure symbolique chinoise. 23, 99, 134.

Bach-h6 so-n. — La montagne du Tigre blanc, dans la chaine des C6n-16n. 134.
Bag-nhac phu. — Nom d’un lieu d’attente dans I’enfer des Bouddhistes chi-
nois. 205.

Bac-ninh. — Ville du Tonkin. 66, 88, 122, 130, 131, 132.

Ba-cO. — Divinite populaire annamite, 1.', 'ocr', 'review', false),
(317, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n317.jpg', 'CCLXXX

Ba-gia-la. — Nom d’un diable. 51.

Ba-la-mat. — Transcription du Sanscrit Paramita, moyen de saint. 81 .

Ba-lao. — Personnage allegorique de cortege annamile. 70.

Ban-bog (cdi). — Table portative pour Poffrande des cinq couleurs dans les
corteges funeraires. 69.

B.anh-giay. — Pain de riz glutineux, qu’on donne dans les repas funeraires. 86.
Banh-kieu. — Esprit gardien de la partie gauche du corps. 42, 57.

Banh-cit. — Esprit gardien de la partie centrale du corps. 42.

Banii-ch.vt. — Esprit gardien de la partie droite du corps. 42.

Bao-ba. — Probablement le mont Merou. 12.

Bao-tim (dia nguc). — Enfer dans lequel les damn&s ont le coeur arrache. 162.
Bao-trang (dia nguc). — Enfer dans lequel les damnes ont les intestins arra-

ches. 185.

Bao viro’Na. — Le roi du Tresor precieux, nom chinois de Tciiatrapati, qui
gouverne I’Ouest du Djambudvipa (q. v.). 193.

B.\t-bu’u. — Serie de huit objets symboliques que Ton porle dans les cor-
teges. 72.

Bat-gio’I. — Diable a tele de cochon, personnage allegorique qui figure dans
certains corteges. 70.

B.\t-niia. — Formule de priere ; nom du bateau qui transporle les ames dans
I’autre monde. 11, 72^ 79.

B.yT-THiET-xuYEN-TAi (t?ia — Enfer ou I’on arrache la langue et oil Pon

perfore les joues. 182.

Bat-thu-cu*6''C-giap {dia ngiic). — Enfer oil Ton arrache les ongles. 162.

B.lu (so-n). — Nom d’une montagne. 134.

Bien {cdi). — Panneaux funeraires transparents sur lesquels sont ecrites des
formules laudatives, qui variant selon le sexe du defunt. 73.
Bi£n-thanh viro''NG. — Nom du roi, ou juge supreme de la sixieme region

infernale. 175. 179.

B''inh-bang viro-NG. — Nom du roi, ou juge supreme de la huitieme region
infernale. 184.

Bi-sa-mon. — Transcription du mol Mongol Bisman (tegri), divinite du brah-
manisme moderne. 23.

Bo-cai B.\i vu''O’NG. — Nom honoritique posthume d’un guerrier annamile du
VHP siecle, dont letombeau est a Ha-noi. 88.

Bo-be. — Transcription du Sanscrit Bobhi ; supreme intelligence, etat parfait.
11, 223.

Bo-kinh-so’. — Bibliotheque tenebreuse, lieu de supplicede I’enfer. 158.
Bong-bau. — Personnage legendaire, chef des iles Fortunees, invoque par les
devots annamites. 14.

Bu''c-tru’O’NG. — Panneau d’etoffe avec sentence funeraire, porte aux enterre-
ments. 69.', 'ocr', 'review', false),
(318, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n318.jpg', 'CCLXXXI

c

Ca-di$p. — Noin annamite du Boiiddha Kas’yapa. 7.

Gang. — Norn chinois d’une constellation situee enire le Sud et I’Est (la
Gour). 25.

Ganh {cdi). — Petit tympan de cuivre ; instrument de musique. 73.

Gao bien ou Cao-vwo-ng. — General chinois qui s’empara de I’Annam el s’en lit

proclamer roi ; IX® siecle. 101, 122, 123,
133,135.

Gao-mien. — Le Gambodge. 134.

GaO"T6. •- Prononciation annamite du nom chinois Kao-tsou. Empereur
chinois du 11® siecle av. notre ere. 63.

GAM-irNG-THifiN. — Titre d’unlivre taoique. 215.

G.ap-cu’O''C-u''O’NG-sat. — Nom d’un demon. 51.

Gap-sanh. — Morceau de hois dur sur lequel on (rappc pour commander des
mouvenients, dans les [processions el les enterrements. 67.
Gat-linh. — Nom d’un monastere, a Hanoi. 204.

Gat-tinh. — L’Etoile de la Prosperite. 63.

Gau-doi. — - Phrases doubles rimees ; disliques. 71, 138.

Gau-doi-khung. — Distiques funebres. 72.

Gha-ghI. — Nom que les enfants donncnt au second mari de leur mere,
pendant le deuil.

Gha-nhi. — Un des noms annamites du lac Tonle-Sap, au Gambodge. 134.
Ghap-hieu. — Le chef des porteurs, dans un enterrement. 67.

Ghieu-hon. — Petit drapeau que Ton agite pour faire revenir Game d’un
mort. 57.

Ghieu-thang. — Nom d’une princesse qui mit fm, sous le nom de Ly Ghieu-
hoang, a la dynastie annamite des rois Ly. 129.
Ghi-nam-cham. — Nom chinois de iaboussole des navigateurs. 103.

Gho’-lAn. — Le grand marche ; ville chinoise aupres de Saigon. 67, 90.
Ghuan-be. — Divinite aux bras multiples; forme annamite de Tchundi. 32.
Ghu-cong. — Personnage celebre de la Ghine, qui vivait onze cents ans avant
notre ere, et a qui on attribue I’invention de la boussole. 7.
Gnu-Tird’C. — Nom d’une etoile. 134.

Gum-VAN. — G’est-a-dire le caracth^e iO.OOO; \eS''wasHka, signe du Bouddhisme
esoterique. 68.

Ghung-sinh. — La vie universelle, un des cinq centres de corruption des livres
bouddhiques. 192.

Ghuy. — Nom d’une constellation chinoise, VEperon. 26.

Ghuen-kiep-so*. — La region ou s’opere la transmigration des ames. 193.
Ghuyen-luan viro-NG. — Souverain de la lOe region infernale. 192.

G6-G1A-NI. — Nom d’un continent a I’Ouest du mont Merou (Aparagodana;. 193.', 'ocr', 'review', false),
(319, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n319.jpg', '— CCLXXXII

Cu-LOA. - Ville antique du Tonkin, dans la province de Bac-ninh, ancienne
capitale du royaiime de An-lac ; elle fut ruince au Ille siecle avant
notre ere. 88, 123.

CoN-LON. — Nom de monlagne. En matiere religieuse, c’esl le pays des Esprits
et des Genies. 04, 131 .

CoN-ui. — Prostituee; personnage allegorique ligurant dans certains corteges.
70.

CoNG-Giir-THiEP-KY. — Titre d’un livre annamite. 138.

Cu’O’NG-THi. — Nom d’line espece de fantome. 201.

B

Bai-bi. — Le dieu de la Grande Misericorde\ les Annamites en ont fait une
deesse. 16.

Bai-du" {cdi). — Le catafalque des enlerrements annamites. 74.

Bai-ho.\ng. — Ancien nom d’lm chdu du Tonkin, dans la province de Ninh-
binh. 124.

Bai-la. — [Bai la thank) ; ancienne capitale de I’Annam, jusqu’au siecle ;

ses vestiges existent encore sous les murs de Ha-noi. 88, 101,
122, 123.

Bai-lien-iioa. — hd, grande jlenr de lotus'', nom d’une amulette couverte de
caracteres sanscrits dont on recouvre le cadavre. 33.
Bai-minii vu^O''NG. — Le prince de la grande lumiere: divinite annamite. 15.
B.u-s6. — Seditde Page d’une personne decedee, quand il comprend une ou
plusieurs dizaines revolues d’annees. 55.

Bai-viet-siV-ky. — .\nnales historiques de I’Annam. 122.

Ba-la-ni. — Transcription chinoise d’un nom Sanscrit: dharani. P’ormules
sanscrites de prieres, que les Annamites psalmodient sans les
comprendre. 27.

Bam-gia. — Village de la province de Ninh-binh, ou naquit le roi Binh Bo-
linh. 124.

B.\n-nguyet (cdi). — Guitare a deux cordes. 73.

Bang-xa. — Village de la province de Nam-dinh. 127.

Ban-tam (cdi). — Guitare a trois cordes. 73.

B.yn-t''i (cdi). — Guitare a quatre cordes. 73.

B.\m-thi. — Mere du roi Binh Bo-lTnh. 124.

Be. — Nom d’une constellation chinoise. 25.

Ben-song-&anii. — Lanternes carrees portees dans les corteges. 72.
Beu-quang-thap. — Tour funeraire ou stoupa d’un bonze du monastere de
Lien-phai, a Ha-noi. 92.

Bia-ly. — Geomancie. 70, 96.

Bia-tang. — Forme chinoise et annamite du Bouddha Ksitigarbha. 70, 212.', 'ocr', 'review', false),
(320, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n320.jpg', 'CCLXXXIII —

Bi''ch-mAu. — La premiere femme Idgitime defunte, quand le veuf se remarie. 230,
^icH-TON. — Heritier a qui incombe le soin du culte des ancetres a defaut du
fils aine. 236.

— Lefilsaine, heritier a qui incombe le soin du culte des ancetres. 234.
Bieu-tang. — Compliments de condoleances, visiles funeraires. 66.
ttiNH-BANG. — Village de la province de Bac-ninh, palrie et lieu de sepulture
des rois annamites de la dynaslie des Ly. 89, 120.

Binh coNG-TRir. — Pere du roi Binh BO-linh. 124, 125.

Binh tien-hoang. — (Binh Bo-lTnh). — Chef de partisans qui devint roi de I’An-
nam, au Xe siecle de notre ere. 88, 120, 124^ 125, 126.
Boan-ngu. — Fete du cinquieme jour du cinquieme mois. 144.

Boc-cu*6''C. — Bivinite supreme d’une secte particuliere de sorcellerie annamite ;

son nom signifie Pied unique, et ce personnage est ainsi nomme
parcequ’il ne possede que la demie parlie laterale d’un corps
humain. 1 .

Bong. — Sorcier; mMium. 1.

Bong-nhac phu. — Un des cinq departements d’attente ou se rendent les ames
apres la mort. 205.

Bo-thi (viro’ng). - Souverain juge de la neuvieme region infernale. 188.
Bo-thong. — Juge infernal. 205.

Bo-tuy. — Porteurs dans un enterrement. 66.

D

Bich-kinh. — Le livre sacre des Changements. 196.

Biem-la (viro-ng). — Yama; les Annamites eu ont fait le souverain juge de la

cinquieme region des enfers. 169, 173, 215.
Biem-phu-de. — C’est le Bjamboudvipa, un des quatre continents, de la cos-
mologie bouddhique, qui entourent le mont Merou. 193.
Bu-h6n. — Les ames errantes. 201.

G

Ganh. — Porter les fardeaux a I’epaule, au moyen d’un fleau ou balancier
(Bon) 73.

Giag. — La Come-, nom d’une constellation du Zodiaque chinois. 25.
Gia-la-dai-hac. — Nom d’un Bouddha. 9.

Gia-le. — Rituel domestique chinois. 2.

Gia-na. — Nom d’un Bouddha. 17.

Gian-dinh ((?e). — Roi d’Annam qui succeda aux rois II6 (1407). 130.
Giang-vu. — Nom d’un village des faubourgs de Ila-noi, sur I’emplacement de
Bai-la, 88,', 'ocr', 'review', false),
(321, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n321.jpg', '— CCLXXXIV —

Giao-ciiau. — District des Giao (Ghi), ou des Pieds fourchus, ancien nom de
tribu d''es Annamites. 88.

Giap. — Association communale annamite d’origine chinoise. 86.

Gia-viIn. — Sous-prefecture (hiiyen) de la province de Ninh-binh. 89.
Gio-tuan. — Mesure de distance etablie sur une journee de marche; transcrip-
tion du Sanscrit Yodjana ; usite seulement dans les livres Boud-
dhiqiies. 158.

Go b.ach-dan. — Bois de santal. 140.

Go tao. — Bois de jujubier. 140.

H

Ha-ba. — Probablement une contraction, dans la transcription cliinoisc, du Sans-
crit Abh.asvaras, les dieux de la lunnere. 15.
ll.Ai-DU’O’NG. — Ville du Tonkin. 122.

Hai-piiong. - - Ville et port du Tonkin. 101.

IIam-thonc. — Nom d’un empereur de Chine (IXesiecle). 122.

H.ang sccn. — Nom d’une montagne dans le Tche-li (Chine). 205.

IIa-nguyen. — Periode ou division conventionnelle de la vie humaine. 118.
II.ANH sow. — Nom d’une montagne chinoise dans le Hou-nan. 205.

II.AN-TiN. — Guerrier chinois dont on ecrit le nom sur cerlaines amulettes. 62.
IliNii-HO-CAU-GLAO. — Diable chinois. 51.

116. — Nom d’une dynastie de rois annamites. 130.

IIoA-CAi. — lln des signes de la boussole geomantique. 9, 15.
rioA-CHiNH. — Celebrc geomancien chinois qui exerga jadis son art enAn-
nam. 135.

IIoA-LU*. — Ancienne capilale del’Annam, sous les dynasties Ginh et Le (ante-
tcrieure), X et XI® siecles, et dont les vestiges se trouvent dans la
province de Ninh-binh. 126.

llo.ANg-.AN. — Monastere situe pres du grand Lac de Ha-noi. 92.
lloANG-CAO-KiiAi. — llomme d’Etat annamite contemporain. 91.

Hoang-oe. — Empereur chinois semi-legendaire, qui aurait regne 26 siecles
avant notre ere. 8.

Hoang-dieu. — Gouverneur de Ha-noi qui se suicida apres la prise de la ville par
les Fraiifais. 83.

Hoa sow. — Montagne chinoise dans le Chen-si. 205.

Hoang-phuc. — Geomancien chinois du IX^ siecle; auteur, avec Cao-bien, d’un
traite de geomancie locale annamite dont il existe encore
des copies manuscrites. 122, 135.

lloAT-vo-THU''O''NG. — Signitie impermanence de la vie. Axiome dont les Anna-
mites ont fail un personnage charge de fonctions dans
le royaume des morts. 200.', 'ocr', 'review', false),
(322, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n322.jpg', 'CCLXXXV

Hoi-Diro-NG-NHAN-QUA. — Tilre d’lin livre annamite d’eschatologiepopulaire. 204,
HO-minh. — Nom d’un Bouddha. 7.

Ild-SAT-TRtNG-TANG. — Diable chinois. 51.

Hue-thong. — Roi annamite, avant-dernier de la dynastie des Ly. 129.
Hu’NG-nh.an. — Localite de la province de Thai-binh, an Tonkin, on sont
enterres les rois de la dynastie des Tran. 89, 130.
Htong-hoa. — (Encens et feu), Part inalienable d’heritage destinee assurer
les frais du culte de ancetres. 141, 133 et 55.

Hu’O’NG-Lir. — Encensoir. 73.

Huyen-vu, — Tran-Vu. — Divinite chinoise, adoptee par les Annamites qui en
ontfait le palladium de Ha-noi. Sa statue de bronze noir, bien
connue dans la capitale du Tonkin, est appelee par les Fran-
gais le Grand-Bouddha. 8, 23, 134.

R

Kao-tsou — {Annamite Gao-l6), empereur chinois de la dynastie des Han. 206
av. J.-G. 124.

Kao-tsoung. — Empereur chinois de la dynastie des T’ang, 650 de notre ere;
il canonisa Lao-tse. 7.

Ke-mau. — Appellation des femmes legitimes sucessivement epousees aprAs la
mort de la premiere. 236.

Ket-giot-chua. — Nom d''un Genie. 15.

Khan sctn. — Haut tumulus qui existait autrefois dans la citadelle de Ha-noi,
derriere les greniers royaux. 121

Khanh. — Plaque sonore en pierre ou en metal; instrument d’appel. 72.
KHOi-cu''O-NG-THiro’NG-MA, — Nom d’un diable. 51 .

KhO-khao. — Nom d’un diable. 50.

Khoi-tinh. — Etoile voisine de la Grande-Ourse.Undes acolytes dudieutaoique
de la Litterature. 50.

Khong-tu". — Gonfucius. 7.

Khue. — Gonstellation du Zodiaque chinois. 25.

Khiep. — Transcription du Sanscrit Kalpa. Duree d’un univers dans la cosmo-
logie Bouddhique. 152.

Ktm-cu*0’NG. — Genies guerriers protecteurs du Bouddisme. 15, 54, 72, 209.
KiM-BONG. — Le Gargon d’or ; personnage bouddhique, acolyte de la deesse
Quan-am. 210, 213.

Kim-.ma. — Village sous les murs de Ha-noi, sur I’emplacement archeologique de
Hai-la. 88

Kim-thanh. — Ville antique construite par Gao-bien en dehors de Hai-la. 122,

123.', 'ocr', 'review', false),
(323, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n323.jpg', 'CCLXXXVI

L

La-ban {ou la-kinh). — Grande boussole geomantique chinoise et annamite.

103.

La-hau-ciia. — Transcription du Sanscrit Rahula; premier tils du Bouddha
Sakyamuni. 13.

Lanh-tri. — Snpplice de la mort lente. 189.

Lao-quan {Liw-tit). — Ein chinois ; Lao-tse. Philosophe chinois que les

taoistes revendiqiient pour maitre. 7, 22, 53, 57,
78.

Le. — Nom d’une dynastie de rois annamites; il y eut ceux de la dynastie
anterieure et ceux de la dynastie posterieure. 89, 122, 124, 130,
LI-sinh. — Mailre de ceremonies dansun cortege. 67, 69, 74.

LikN-niAi-TU*. — Monastere bouddhique, de fondation royale, dans les fau-
bourgs de lla-noi. 92.

Liku. — Le saule ; constellation do Zodiaque cbinois. 26.

Long vircrNG. — Roi des dragons ; il y en a un grand nombre, ils habitenl le
fond des eaux. 15, 52, 178.

Luc-bao. — Les six degres ou conditions de Lexistence, pour les bouddhistes ;
(Sanscrit Gati). 151 .

Luc-tri-than-thong. — litre d’un livre taoique, traitant de la connaissance

t/e.s six Genies. 46.

Lu''O’NG. — Nom d’une mesure de capacite dans Tantique principaute chinoise
deMan. 134, 161.

Lu*u-ly. — Pierre precieuse; lapis-lazuli. 13.

Ly. — Nom d’une dynastie de rois annamites. 89, 120, 129.

Ly chieu-hoang. -- Princesse annamite qui regna au XIIP siecle de notre ere,
et dont le regne mit fm a la dynastie des Ly. 129.

Ly thanh-tong. — Roi annamite, fondateur, au XI® siecle, du temple dit du
Grand-Bouddha de Hanoi. 23.

M

Ma. — Demons puissants. 150.

Ma-de. — Plantain d’eau. 25.

Ma-hu-la. — Transcription d’un mot Sanscrit, probablement Mahoraga ; demon
a forme de serpent. 51 .

Man. — Principaute chinoise de I’antiquite. 161 .

Mao. — Nom chinois des Pleiades. 25.

Ma-phong. — Sceau magique. 82.

Mau-giap. — Un des points de la boussole geomantique. 9.', 'ocr', 'review', false),
(324, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n324.jpg', '— CCLXXXVII

Ma viraNG. — Le roi des Ma, ou des demons. C’est le Mara des livres indous. 150.
Ma-yen sctn. — Rocher abrupt sur le sommet duquel se troiive le tombeau du
roi Rinh Tien-hoang, dans la province de Ninh-binh. 89.
Me-ghI;. — Seconde femme (legitime) du pere. 137, 236.

Menh-ba. — Personnage fabuleux qui atteignit la plus extreme vieillesse sans
perdre sa force et sa fraicheur, et que les Ghinois ont place aux
enfers en qualite de Genie de la Terrasse de I’oubli. 196.
Me-thang. — Le breuvage de I’onbli. 196.

Mieng-tiet. — Lanternes carrees portees dans les corteges. 73.

Minh. — La destinee ; un des cinq centres de corruption des Bouddhistes. 192.
Minh-manh. — Roi annamite. 89, 149.

Minh-tinh. — Grand panneau vertical precedant les enterrements, et sur
lequel on ecritles noms du defunt. 67.

Mq. — Tombeau degazon, tertre funeraire. 87, 89, 90, 256.

Mo. — Piece de bois evidee sur laquelle ou frappe ; instrument d’appel ; sert a
scander les versets des prieres dans les temples. 57.

Moc-kiiach. — Fantomes desarbres. 201.

Mon-tao. — Un des noms du Genie de la cuisine. 169.

Mu-cau (cdi) — Couronne de feuilles ou de paille, retenue sous le menton par
line corde grossiere ; coiffure du plus grand deuil, portee
seulement pendant I’enterrement. 75. 136.

Mu-chuoi (cdi) ou mu-ro-m. — Voyez Mu-cau.

Mu-man. — Voile de coton, en forme de capulet, coiffure de deuil. 137.
Muc-lien. — Personnage bouddliique qui descendit aux Enfers pour y chercher
sa mere ; Maudgalyayana. 72, 212, 416 etsuiv.

My-loc. — Localite de la province de Nam-dinh. 126.

My-nito''NG. — Princesse du IIP siecle avant notre ere, dont le tombeau, ou
plutot le temple funeraire existe encore a Cd-loa, province
de Bac-ninh. 88.

N

N41-HA. — Le ffeuve de la Detresse, dans la dixieme region infernale. 192.
Nam-binh. — Ville du Tonkin. 122, 126.

Nam-nhac phu. — Pavilion ou departement d’attente, aux Enfers. 205.
Nam-tao. — L’etoile du Sud; un des personnage de la triade de I’Empereur
de Jade. 52.

Nang (cdi). — Longue fourche qui sert a ecarter les branches d’arbres sur le
passage des appareils encombrants des enterrements
luxueux. 75.

Nem. — Gateau de hachis, enveloppe de feuilles^ qu’on oflfre apres le repas
funeraire. 87.', 'ocr', 'review', false),
(325, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n325.jpg', 'CCLXXXVIIl

Ngoai-ho. — Les allies d’une famille. 236.

Ngoc-ban {sorn). — Nom d’une montagne hypothetique ou se Irouveraieut
en permanence neuf dragons. 76.

Ngoc-de on Ngoc-fiodng . — L’Empereur de Jade, divinite supreme des laoi’stes.

52, .53, 209.

NGOC-Nir. — La dlle de Jade; acolyte, avec le gargon d’Or, de la deesse
Quan-am. 210. 213

Ngu. — Le Danger-, Constellation du Zodiaque chinois. 25.

Ngu-b.ao-gitu-kinh. ■ — Nom d’un diable chinois. 51.

Ngu-lTnii. — Nom d’un massif montagneux snr la frontiere sino-annamite. 136
Ngu-quan vu''O’NG. — Souverain Jugede la quatrieme region infernale. 165.
Ngu-thien. — Ancien nom d’un territoire de la province de Thai-binh,
aujourdhui Humg-nhan, on sont inhumes les rois de la
dynaslie des Tran. 130.

Ngu''U-tat. — Feuilles d’achirante. 26.

Nguyen. — Nom de la dynastie actuellement regnante en Annam. 89.
Nguy£n-ban. — Jour de Fan annamite. 143.

NGUYiN-Hiru-B6. — Ancien vice-roi du Tonkin. 66.

Nguyen-tinh-quang. — Nom d’un diable celebre. 43.

Nguyen-tuyen-an. — Heros d’une aventure qui fit abroger une loi speciale

sur les conditions du manage. 138.

Nha-minh-khi. — Simulacre de maison en bambous et papier, que Fon trans-
porte dans les enterrements, et qui sert de repos a Fame
du mort. 69.

Nhan viroNG. — Le roi des hommes ; gouverne FEst du Djambudvipa (q. v.). 1 93.
Nat-tao. — Nom d’un village de la sous-prefecture de Trieu-thien. 126.

Nhi (cai). — Instrument de musique, sorte de violon a deux cordes. 74. ,
Nhiep. — Nom d’un miroir infernal dans lequel les ames des morts voient
apparaitre tons les actes de leur vie. 138, 208, passim.
Niiiep-kinh-tay. — La terrasse sur laquelle se trouve, aux Enfers, le miroir
Nhiep. 158.

Niii-ha. — Fleuve de la boucle d''oreille-, nom poetique du Fleuve Rouge au
voisinage de la capitale. 121.

Nhu''-lai. — Pronunciation annamite d’un desnoms chinois du Bouddha Sakya-
muni. 21, passim.

Nqi-ham. — Face interieure non peinte d’une tablette funeraire ancestrale.
141, 142.

N6n-c6-ganh. — Chapeau special des porteuses d’encensoir dans les enter-
rements et autres corteges. 73.

Nu*. — La Vierge; Constellation du Zodiaque chinois. 25.

Nung so’N. — Tertre sur lequel etait construit, a Ha-noi, le palais royal sous la
dynaslie des Ly. 121.', 'ocr', 'review', false),
(326, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n326.jpg', '— CCLXXXIX —

0

Oc-THiEU-THACH. — Point geographique de la Cosmologie bouddhique des
chinois. 155, passim.

Ong-dich (cat). — Flute de bambou. 73.

P

Pha-bia, — Norn d’un Enfer. 53.

Phan — Genre de sepulture. 87, 90, 256.

Phan-dien.. — Face exterieure peinte d’une tablette funeraire ancestrale. 141.
Phan-ham. — Ceremonie rituelle du repas du mort. 10, 18.

Phan-hfo’NG-hoa. — Pa? / (pour) I’encens et le feu; partie inalienable d’un heri-
tage destinee a assurer le culte des ancetres. 234, passim.
Ph.^n-quan. — Celui qui, dans les Enfers, tient le registre des actions des hom-
ines; il y en a plusieurs dans chaque region infernale. 183.
Phan-tuyet-tit. — Part des morts sans posterite; biens voues au culte. 234.
PiiAP-BAO. — Le Tresor de la loi; un des termes de la trinite bouddhique. 41.
Phap-tuan. — La Roue de la loi; traduction chinoise du Sanscrit Dharmatcha-
KRA, embleme bouddhique du cycle des transmigrations. 192.
Phat-b.Io. — Le precieux Bouddha ; un des trois termes de la trinite bouddhi-
que. 41 .

Ph4T-ma. — Le cheval divin, ou du Bouddha ; sceau magique. 82.

Phat-nhan. — L’homme du Bouddha, c’est le nom d’un sceau magique. 10.
Phat-o-bai. — Nom d’un continent de la Cosmologie bouddhique, le Purvavi-
deha. 193.

Phat-tran. — Chasse-mouches en criiis de cheval. 73.

Phien-nao. — Les miseres de la transmigration; line des cinq corruptions des
livres bouddhiques. 192.

Phong-b6, — Nom d’un Empereur imaginaire ; personnage de I’eschatologie
bouddhique chinoise. 201 .

Phong-thuy. — Pron. annamite des mots chinois Feung-choui ; lois na-
turelles empiriques sur lesquelles les Chinois ontbase tout
un systeme de gcomancie. 103, 165.

Phu-ban. — Piece du fardeau; morceau d’etoffe cousue au collet de I’habit de
deuil, et qui pend dans le dos. 136.

Phuc-hi. — Fondateur legendaire de la societe chinoise, 27 ou 28 siecles avant
notre ere. 14, 31, 97,

Phijc-linh. — Tubercule alimentaire et medicinal. 25.

PHUNG-HirNG. — Boi, OU plutot chef mililaire annamite du VlIF siecle, dont le
tombeau existe encore a Hanoi, (voy. Do cdi dgii-vwo-ng). 88,

19', 'ocr', 'review', false),
(327, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n327.jpg', 'ccxc

Phito-n. — Petite banderole brodee, suspendue a une hampe, et qiii porte
une formule de priere (Dliarani). 27, 72.
PHU''U''NG-CHEO-BdNG-BU‘(JNG. — Groupe de masques allegoriques figurant dans

les grands enterremenis. 70.

PHiriVNG-DU (cdi). — Dais d’etoffe blanche sous lequel se tiennent les personnages
de qualite dans un cortege d’enterrement. 72.

Phu-thuy. — Sorcier. 1.

Q

Quach-phac. — Geomancien annamile celebre. 133.

OuAN-.YM. — Deesse de la grace divine et de la misericorde. 8, 21, 32, 184.
Quan-be. — Guerrier de I’antiquite, dont les Cliinois et apres eux les Annamiles
ont fait le dieu de la guerre. 184.

Quang-b.\. — Village sur le grand Lac de Ha-noi. 1)2.

Quang-yen. — Ville dll Tonkin. 122.

Qui-cdc TiEN-siNU. — Nom d’un philosophe chinois du IVe siecle avant notre
ere; patriarche tao''iste ; formule dont on se sert pour
composer Pinscriplion du minh-tinh fimeraire. 68.

W

Ka-sua. — Corruption de la transcription chiiioise (A-tu-la) dn nom Sanscrit
Asura, qui designe les plus puissants d’entre les demons. 18.

S

Si-NHiEP. — Homme d’Etal chinois qui administra I’Annam vers le ID siecle
avant notre ere, et qui, rentre dans la vie privee, devint un
remarquable Mucateur des Annamites. 179.

SiNH-Kiii. — Un des points de la boussole geomantique. 9.

SiNH-TiEN (cdi). --Instrument de musique compose de sapeques de cuivre dis-
posees sur deux claquetles de hois. 73.

SiNH-Tir-BAi-HAi. — L’ Ocean de la naissance et de la morl ; I’existence humaine.
81.

So-GiANG (viao-ng). — Souverain Juge dela deuxieme region infernale. 158.
So-N-THAN. — Genies des montagnes. 64.

So-n-y£n. — Fantomes des montagnes ; destinee des ames qui n’ont eu a se re-
procher pendant leur vie que des habitudes de haine ou d’ingra-
• titude. 201.

Su*-BAC. — Etudiant de bonzerie ; aspirant religieux du 2° degre. 91.', 'ocr', 'review', false),
(328, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n328.jpg', '— CCXCI

Su’-CHU. — Etudiant de bonzerie ; aspirant religleux du 1®>'' degre. 91 .

STJ*-cy. — Religieux annamite ; bonze du 2“ degre. 91.

Sir-GIA. — Esprit guide de I’arae apres la mort. 56.

Su''-oNG. — Religieux annamite ; bonze du 3e degre. 91 .

Sir-TO. - Religieux annamite ; bonze du ler degre. 91 .

T

Ta-ao. — Geomancien dont les ecrits sont populaires au Tonkin. 132, 135.

Tai-k[. — Symbole chinois de dualite genesique. 4. 5, passim, (prononciation
annamite: Thai-cipc ] voy. 96; voy. aussi dm-dic^o-ng .

Tam. — Le cmir; constellation du Zodiaque chinois. 25.

Tam-bao. — Les trois Tresors; traduction du Sanscrit Triratna, trinite bouddhi-
que 21, 216.

Tam-ra. — Les trois Abondances ; groupe symboliqu e de trois statuettes, tres
communes en Chine. 71.

Tam-bao. — Massif montagneux sur la rive gauche du fleuve Rouge, non loin
du confluent de la riviere Claire. 126.

Tam-boc. — Les trois poisons; les trois fleaux destao''istes; I’envie, la colere et
le crime. 13,

Tam-du''O''NG. — Localite de la province de Nam-dinh, 127.

Tam-giao {kinli). — Rituel des trois doctrines; sorte de fusion des pratiques du
Rouddhisme, du Taoisme et du Confucianisme. 1, 78, pas-
sim.

Tam-gio-i. — Amulette triple dont chaque partie porte un caractere Sanscrit,
et qu’on dispose sur le cadavre. 39.

Tam so''N. — Tumulus historique dont les vestiges se voient encore pres de la
porte Not’d de I’ancienne citadelle de Ha-noi. 121 .

Tang-bao — Le clerge; un des trois termes de la trinite bouddhique. 41.

Tan-quan (viro-ng), — Souverain juge de la premiere region infernale, 155.

Tao-than. — Un des noms du Genie de la cuisine. 185.

Tay-nhag phu. — Montagne du Chen-si. 205.

Tay-san. — Pavilion occidental dans Fenfer chinois. 208,

Tay-so-n. — Norn sous lequel sont connus les rebelles qui mirent tin a la
dynastie des Le. 130.

Tay-xa. — Localite de la province de Nam-dinh. 127.

Thai-am — Grand principe femelle; un des termes de la dualite genfeique
des Chinois. 96.

Thai-binh — i Province du Tonkin, ou sont inhumes les rois de la dynastie
des Tran. 130.

THAi-cy*c. — Le Grand Absolu; principe primordial de la Cosmogonie
chinoise, 96.

21.', 'ocr', 'review', false),
(329, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n329.jpg', '— CCXCII

Thai-du*o\\g. — Grand principe male, un des termes de la diialite gene-
sique des Chinois. 96, 130.

Thai-ha Tan-ap. — Residence de hauls fonctionnaires annamites, aupres de
HtVnoi, oil se trouvent les tombeaux et le temple des
ancetres de Hoang-cao-Khai, ancien vice-roi du Ton-
kin. 91.

Thai-hoa. — Tumulus historique, aujourd’hui disparu, qui se trouvait dans
I’ancienne citadelle de Ha-noi. 121,

Tiiai-nguyen. — Province du Tonkin. QA, 122.

THAi-soaN. — Montagne du Chan-tong, celebre dans I’hisloire religieuse des
Chinois. 206.

Thai-so''.n [vwo-ng). — Souverain juge de la septieme region infernale. 179.
Thai-tue. — Un des points de la boussole geomaiUique 9.

Th.vn-chu. — Tablette funeraire, tabletle ancestrale. 140.

Thang-long. — Nom officiel de Ha-noi ; le mot Ha-noi designe seulement la
ville marchande. 90, 131.

Thang-ngo. — Personnage figurant un Chinois, et qu’on trouve dans certains
groupes allegoriques des processions et enterrements
annamites. 70.

Thanh-ii.a. — Le fleuve de la Purele. C’est le nom de la riviere Claire. 84.
Thanii-hoa. — Province de I’Annam, limitrophe du Tonkin et qui contient les
sepultures de la dynastie eteinle des LA 89.

Tiiang-iioang. — L’Empereur des murailles, personnage mythologique chinois.
205.

Thanh-la (cat). — Petit tympan de metal ; instrument de musique. 67.
Thanh-long. — Le Dragon bleu, un des quatre animaux symboliques. 23,
99, passim.

Thanii-minii. ~ La luniiere pure'', c’est le nom de la fete du troisieme jour
du troisieme mois. 143.

Thanh-ph.an. — CA^''emonie qui consiste a disposer un repas sur la tombe du
mort apres I’inhumation. 81.

Thang-phuc. — Deuil annamite. 136.

Thap. — Tour funeraire, lombeau de bonze. 91.

Thap-bien (vu-ang). — Les rois des dix palais ou subdivisions de I’enfer

chinois et annamite. 155.

That-than. — Porteuses de bannieres a devises dans les processions ; elles
vont ordinairement par deux. 73.

The-kL — Grande bande transversale d’etoffe blanche sur laquelle est une for-
mule ecrite, et qui precede tous les enterrements annamites. 67.
TicH-CA. — Pronunciation annamite du nom de Sakya (Mouni). 7, 21, 223.
Tiiien-cau-c.\u-giao. — Nom d’undiable chinois. 51.

Tmfiu-cu''O’NG. — '' Nom d’une etoile ou plutot d’un Genie stellaire. 9, 54,', 'ocr', 'review', false),
(330, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n330.jpg', 'CCXCIII

Thien-B-Vo. — La voie celeste; nebuleuse. 51, 52.

Thien-be. — Nona annamite d’Indra. 51.

Thien-be Ma-hu''-la. — Nona d’une etoile. 51.

Thien-&u*c. — Nona chinois d’une eloile. 68.

Thien-bu*o-ng. — Un palais celeste dans les croyances eschatologiques chi
noises. 210.

Thien giang — Le fleuve Celeste: la Voie lactee. 52.

Thien-ha. — (Meme sens qiie ci-dessiis).

Thien-ma. — Le Cheval celeste : noin chinois d’une etoile. 125.

Thien-qui. — Le Diable celeste: nom chinois d’une etoile. 51.
Thien-tru''0''i\g. — Localite de la province de Nana-dinh. 120.

Thieu-ky. — litre d’un chapitre du livre des Rites. 237.

Tho-cong. — Le Genie du foyer, 64.

Tho-bia. — Le Genie des biens dela terre. 64, 205.

Tiio-ky. — Le Genie du sol. 50.

Tong-hoa. — Localite de la province de Thai-nguyen, au Tonkin. 64.
Th6-van. — Le Genie des nuages. 64.

Tho-vu. — Le Genie de la pluie. 64.

Tho-xu”ONG. — • Localite des environs de Ila-noi. 86.

Tiiuai\-my. — llarneau dependant de Ila-noi. 84.

Thu6c-me. — Narcotique. 189.

Thu*0’NG-nguyen. — Periode conventionnelle de la vie humaine.''llS.
Thuy-th.an. — Le Genie des eaux. 64.

Thuy-quan. — Le Seigneur des eaux. 15.

Tich — Fantome de fantonae. 153, 193, 196.

Tien-liet. — Localite de la province de Bac-ninh. 179.

Tieu-s6. — Se dit d’un mort qui est decMe a un age intermediaire de dizaines
d’annees revolues. 55.

Tinh. — Le Piiits ; constellation du Zodiaque chinois. 26.

TTnh-quang. — Lumiere pure; traduction chinoise du Sanscrit Vimalanir-
RiiASA, ou bien, contraction de Tink-quang-minh, qui est
le nom chinois du Bouddha Vimalaprabha. 7.

TOc. — Figures symboliques Iracees dans I’espace avec des baguettes d’encens
ou avec les doigts. 47,

Tong-be (vico-ng). — Souverain juge de la troisieme region infernale. 162.
Trag-qui-thwng-ma. - Nom d’un diable chinois. 50.

Tram-phu-lien-tang. — Nom d’un diable chinois. 51.

Tram-thoi. — Deuil d’un pere. 137.

Tran. — Dynastie de rois annamites. 89, 124, 126, 128, 129.

Tran-kh.anh. — Jeune page de la cour des rois Ly, epousa la derniere princesse
de cette dynastie, et devint le premier roi de la dynastie
des Tran. 129.', 'ocr', 'review', false),
(331, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n331.jpg', 'CCXCIV

Tran-nhu''-thu''o-ng-trv. — Religieux laoisle. 17.

Tra-no''-mieng. — Repas funeraire. 86.

Tran Qui-khanh. — Roi d’xVnnam (1410). 130.

Tran Thai-tong. — Norn de regnede Tran-khanh, premierde la dynastie. 192.
Tr.an Thu-bq. — Pere du roi Tran Thai-tong. 129.

Tran-vu. — (Voy. Huyen-vu).

Triku-b.\. — En chinois : Tc/wo-Zo; general chinois qiii s’empara de PAnnam
et s’en proclama roi. 124.

Triel''-thien, — Localile de la province de Nam-dinh. 126.

Trinh-minu Bai-be. — Le Grand Emperetir de la Lumih''e pure, un des noms

chinois d’Indra. 47.

TRjNii TiEN-QUANGi — Vice-roi dii Tonkin dont le lils fonda le monastere de

Lien-phai, a Ha-noi. 92.

Trung. — Genre de sepulture. 87, 256.

Trung. — Se dit d’un double deuil dans une famille. 62.

Trung-b6. — Partie d’une ceremonie funeraire. 75.

Trung-bu''O’NG. — Fete du neuvieme jourdu neuvieme mois^ 144.

Trung-liet mieu. — Temple de ceux qui out brule de fidelile ; edifice situe pres
de Ila-noi. 121.

Trung-ngu\£n. — Division convenlionnelle de la vie humaine. 118.
Trung-quanh. — Le dernier des rois de la dynastie Tran. 130.

Tri ng-thu. — Fete du milieu de VAutomne, le quinzieme jour du huitieme
mois. 144.

Trpong-b.\-ngiii. — Constructeur de la forteresse antique de Bai-la, qui fut
I’embryon de Ha-noi. 122, 131 .

Tnro-NG-NAM. — Appellatif de celui a qui, dans la famille, est devolue la part
d’heritage pour I’entretien du culte des ancetres. 236.
Trong-niiac-phu. — Localisation convenlionnelle de I’enfer chinois. 205.
TRim’G-Toc. — Appellatif du chef de la famille chez les Annamites. 236.
Trpong-yen. Localite de la province de Ninh-binh, au Tonkin, emplacement
de I’ancienne capitale annamite Hoa-Lur. 89, 120.

Tl’g-m.vc. — Village de la province de Nam-djnh, au Tonkin, ou naquit le
premier des rois Tran. 126.

Tu''-bien. — Riens du culte, rizieres. 234.

Te''-hu''U-phan. — Personnage de I’eschatologie chinoise, charge de la designa-
- tion des gens qui vont mourir. 200.

Tu''-linh. — Les qualre animaux surnaturels, symboles chinois, 68.

Tung-so’N. — Montagne du Ho-nan, 206.

Tu''O''ng-vu''O''ng. — Le roi des Elephants, personnage de la mythologie boud-
dhique (Gabjapati), 193.

Ty-SANG. — Les biens du culte, en dehors des rizieres qui sont appelees tip-
dien. 234.', 'ocr', 'review', false),
(332, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n332.jpg', 'CCXCY

Ty-SON (phu). — Localite de la province de Bac-ninli ; patrie des rois de la
dynastie des Ly, qui y ont leur sepulture. 89, 120, 130.
Tu*-th6i. — Deuil d’une mere. 137.

Tuyen-bai. — Le plateau sourcilleux ; VAu-dela des bouddliistes tonkinois. 57.
Tuyen-quang. — Chef-lieu d’une province tonkinoise. 64, 131, 132.
U.YT-DAi-viET. — Un des quatre continents de la cosmologie bouddhique ;
rUlTARAKURU OU KURUDVIPA. 193-

UoNG-TU* (thdnh). — Endroit special de la quatrieme region de I’enfer chinois,
atfecte aiix suicides, 168.

V.YN-xu''O''NG. — Divinite taoique de la Litteralure. 51, passim.

Van-phuc. — Village de la banlieue de Ha-noi, sur reniplacement de la ville
ancienne de Bai-la. 88.

VjSn-chi. — Emplatre medicinal. 26.

Vo-TiroNG. — (de toute existence), en Sanscrit : Anitya. 16.

Van-vito’NG. — En chinois Ouen-onnng ; pere du fondateur de la dynastie
chinoise desTcheou ; regna de 1231 a 1135 av. .I.-C. 98, 105.

VoNG-HU^O''NG. — Terrasse ou les damnes, apres leur mort, doivent d’abord
monter et d’ou ils voient, d’un seul coup d’oeil, tons les
raalheurs qui doivent dcsoler leur famille et leurs amis,
comme consequence de leurs propres fautes. 173, 174.

Vu-viro-NG. — litre posthume du fondateur de la dynastie chinoise des Tcheou,
fds de Yan-vu''O’ng. 8, 43.

X

Xa-ra. — Transcription du Sanscrit Saha, ou Saiialoka. Denomination cosmo-
logique bouddhique. 21,42.

XiEM-THANH. — La capitale de I’ancien royaume de Champa. 134.

XuY-Yiru. — Personnage legendaire chinois, sorte de Vulcain. 8.

Y

A’a. — Sorte de demon qui s’empare du cadavre apres la mort; tres probable-
ment une derivation de Yakcha. 44, 59.

Yen-dito-ng. (vwo-ng). — Roi annamite de I’antiquite, fondateur de C6-loa. 88.
Yen-trach. — Village de la banlieue de Ha-noi. 204.', 'ocr', 'review', false),
(333, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n333.jpg', '', 'ocr', 'review', false),
(334, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n334.jpg', 'ERRATA

Page 7
— 9

— 11

- 41

- 69

- 72

- 73

- 74

81

91

12''2

123

132

136

162

162

163

192

193
205
228
234

- Note 6 : au lieu de : transmuter, lire : transmuer.

-Notel ; au lieu de : se reincarna dans, lire: se reincarna en
qualite de.

- L. 28 : au lieu de : Bat-nha, lire ; Bat-nha.

■L. 21 : au lieu de: Sanga, lire: Samgha.

- Au lieu de : la 6^ planche nous montre, lire : la 6® planche bis

nous montre.

■All lieu de: un buffet ambulant (pi. 18), lire : un buffet ambu-
lant (pi. 18

- L. 21 : au lieu de : ganb, lire : don.

■L. 19 : restiluer la phrase ainsi qu’il suit, en ajoutanl les mots
en italique:... est suivi du groupe des disciples du maitre
precedes du le-sinb.

- Note : au lieu de : S’ila, lire : Sila.

■ L. 22 : au lieu de : couverte, lire : convexe.

■Aulieu de: tig. 81, lire: fig. 78.

■Sous la figure 8i, placer cette legende: tableau des Bat quai.

- L. 24 : aw lieu de : geonnancie, lire : geomancie.

■ Au lieu de: ibanb-phuc, lire: tbanh-pbuc.

■ 6o : au lieu de : kiein, lire : kien.

■10°: AM lieu de : co’irc, lire : cu-o’c.

■5° : au lieu de : Doan, lire : Doan.

■ Note 3 : au lieu de : cboc, lire : troc.

Note 7, derniere ligne ; au lieu de : dai, lire : dan.

Note, ligne 4: au lieu de: Ghan-si, lire: Chan-tong.

Paragraphe 6 : au lieu de: horribe, lire : horrible.

Paragraphe 6, derniere ligne : au lieu de : de dich-tir, lire :
le dich-tir.

Nota. — Le numerotage de la serie des planches du cortege passe direcle-
ment de 14 a 16 et de 22 a 24. II n’y a done pas de planche 15 ni de plan-
cbe 16.', 'ocr', 'review', false),
(335, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n335.jpg', '', 'ocr', 'review', false),
(336, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n336.jpg', 'PLACEMENT DES GRAVURES HORS TEXTE

PI. 1. — Frontispice du Rituel des trois Doctrines. (Feuille du litre).

PI. 2. — Bandeleltes funeraires. — P. 20. 2\.

PL 3. — Pour recouvrir une des parois laterales interieures du cercueil.
P.38. 39.

PI. 4. — Pour recouvrir a I’interieur le couvercle du cercueil. P. 40. 41.

PI. 5. — Pour recouvrir la seconde paroi laterale interieure du cercueil.
P. 42. 43.

PI. 6. — Pour recouvrir la paroi interieure du fond du cercueil.

PI. 7. — Boussole geomanlique. P. 78. 79.

PI. 8. — Tombeau d’une indigene de Saigon au temple de Lien-phai, a Ha-noi.
P. 90.91.

PI. 9. — Tombeaux de bonzes au temple de Lien-phai, a Ila-noi. P. 94. 95.

— Les planches du cortege funeraire ont un numerotage special, de 1 a 36;
elles doivent former comme un album et se placer apres les pieces justificatives,
avantl’Jndex. Leur ordre de succession est a la maniere chinoise, de droite a
gauche; la pi. n® 1 est done la derniere de la serie, la pi. 2 I’avant derniere,
etc.

Le numerotage de cette serie de planches, ainsi qu’il est dit a VErratiim,
passe directement de 14 a 16, et de 22 a 24. II n’y a done pas depl. 15 ni de
pi. 16.', 'ocr', 'review', false),
(337, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n337.jpg', 'HANOI. — IMP. F.-H. SCHNEIDER', 'ocr', 'review', false),
(338, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n338.jpg', 'PI. 36. — Le deuil.', 'ocr', 'review', false),
(339, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n339.jpg', '', 'ocr', 'review', false),
(340, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n340.jpg', '', 'ocr', 'review', false),
(341, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n341.jpg', '', 'ocr', 'review', false),
(342, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n342.jpg', 'm

IH. M

Gruupe lies tambours el ties musettes juaebres.', 'ocr', 'review', false),
(343, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n343.jpg', '', 'ocr', 'review', false),
(344, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n344.jpg', 'PI. 33. — Groupe des disciples precedes du Le-sinh.', 'ocr', 'review', false),
(345, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n345.jpg', '', 'ocr', 'review', false),
(346, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n346.jpg', '', 'ocr', 'review', false),
(347, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n347.jpg', '', 'ocr', 'review', false),
(348, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n348.jpg', 'lies musiciens.', 'ocr', 'review', false),
(349, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n349.jpg', '', 'ocr', 'review', false),
(350, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n350.jpg', 'Pi. 30. — Porteuses d''eventaiis, de chasse-mouches el d"'' encensoirs . — Lea hijonx du defunl.', 'ocr', 'review', false),
(351, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n351.jpg', '', 'ocr', 'review', false),
(352, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n352.jpg', 'Pi. 29. — Porteuses de hannihes et tie lanternes', 'ocr', 'review', false),
(353, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n353.jpg', '', 'ocr', 'review', false),
(354, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n354.jpg', 'PL 28. — Cortege fiminin, offrande de fleurs.', 'ocr', 'review', false),
(355, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n355.jpg', '■ >V. , ^ ,1

V

•’ ■ }
( ''■

‘''0i.

''*.W’

‘ V

h'' •''
/ ■

«

r.

ii-: Vm', 'ocr', 'review', false),
(356, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n356.jpg', 'PI. 2T. - ■ Olf7''a)ide des lotus.', 'ocr', 'review', false),
(357, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n357.jpg', '', 'ocr', 'review', false),
(358, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n358.jpg', 'Pi. 26. — Distiques funeraires.', 'ocr', 'review', false),
(359, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n359.jpg', '', 'ocr', 'review', false),
(360, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n360.jpg', 'PL 25. — Distiques'' fiiniraires.', 'ocr', 'review', false),
(361, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n361.jpg', '', 'ocr', 'review', false),
(362, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n362.jpg', 'PI. 24. — Distiques sur des panneaux allegoriques, el groupe des huit fruits symboliques.', 'ocr', 'review', false),
(363, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n363.jpg', '■\r;-

I

''.t

1^- ■*■

S:’^*

• ‘-i! Vr.*^ .V;

V'' >.'' '' ‘’T-

,f ;•

■>

y

K‘- '']

V\ "

fe’ ■
> •''

V', 'ocr', 'review', false),
(364, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n364.jpg', 'PI 22. — Les ^ventails cfapparat et les hint oh jets precieux.', 'ocr', 'review', false),
(365, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n365.jpg', '', 'ocr', 'review', false),
(366, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n366.jpg', 'PI. 21. — Groupe des lanternes doubles.', 'ocr', 'review', false),
(367, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n367.jpg', '', 'ocr', 'review', false),
(368, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n368.jpg', '', 'ocr', 'review', false),
(369, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n369.jpg', '', 'ocr', 'review', false),
(370, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n370.jpg', 'dais des personnages de distinction.', 'ocr', 'review', false),
(371, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n371.jpg', '►V'' •

Vi:

v:/,-', 'ocr', 'review', false),
(372, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n372.jpg', 'PI. i8 bis. — Le bullet poriulif.', 'ocr', 'review', false),
(373, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n373.jpg', '', 'ocr', 'review', false),
(374, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n374.jpg', '', 'ocr', 'review', false),
(375, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n375.jpg', '', 'ocr', 'review', false),
(376, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n376.jpg', 'PI jj — le bateau qui conduit Vdme.', 'ocr', 'review', false),
(377, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n377.jpg', '', 'ocr', 'review', false),
(378, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n378.jpg', 'PI. i6. — Le lion de fruits.', 'ocr', 'review', false),
(379, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n379.jpg', '', 'ocr', 'review', false),
(380, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n380.jpg', 'PL d4. — Ojjrande du hois d^Aigle.', 'ocr', 'review', false),
(381, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n381.jpg', '', 'ocr', 'review', false),
(382, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n382.jpg', 'PL iS: — InscripHofift laudatives,', 'ocr', 'review', false),
(383, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n383.jpg', '', 'ocr', 'review', false),
(384, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n384.jpg', 'PI, 12. La montagne.', 'ocr', 'review', false),
(385, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n385.jpg', 'V''

■li

V v

.''■■

■''• . '' •/'' ^ / ;', 'ocr', 'review', false),
(386, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n386.jpg', 'Pt. H. — Inscriptions laudatives.', 'ocr', 'review', false),
(387, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n387.jpg', '', 'ocr', 'review', false),
(388, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n388.jpg', '', 'ocr', 'review', false),
(389, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n389.jpg', 's .

\\

^ ,

y":

c', 'ocr', 'review', false),
(390, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n390.jpg', 'Pi. 9. — Inscriptions laudatives.', 'ocr', 'review', false),
(391, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n391.jpg', '', 'ocr', 'review', false),
(392, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n392.jpg', 'PI g — Inscriptions laiidatives.', 'ocr', 'review', false),
(393, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n393.jpg', '', 'ocr', 'review', false),
(394, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n394.jpg', 'pi^ 7. — Les trois abondances (tam da).', 'ocr', 'review', false),
(395, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n395.jpg', '*''■„* t ''■ .

''.■ ''"• ■■ ■

vf;'' V.. :.,s'', • >i . ■

-'' t.''‘i''''''‘0 ■•'' ''■"’••

J''v'':

■ v-‘, ■ .-V--- :;, -''''I*-''

•^ • ••. '' • ■ . ''■■''.■:■•,,■■ ■,''•'' .Vv-W.''. /< ■<i''-M''>

5i'' '' <•''■

*''’ '' '' ■"

^■. ^ , , ,

. jiA ■ t*

■... ^. \ •A''X I. ,.• /• •- . f,^ I.

^ - .... >. *J

''i.-v''. .'' .'' ■''-■!'' '' ..f;-'' w " .>>•■■ vV.''i''., -ii'' •. ■

'' f*.i'' ‘ V • , -. '' ''-ii:''. ■ V*-'' • ''.c ''v^'' ..-

'''' - . .v>A

'' ''f '' ''■ " ’5', 'ocr', 'review', false),
(396, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n396.jpg', 'PI 0 lis, — Groupes des masques allegoriques (Phirmig cheo dong diro-ng),', 'ocr', 'review', false),
(397, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n397.jpg', '', 'ocr', 'review', false),
(398, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n398.jpg', 'PI. 6. — Offrande des cinq couleurs.', 'ocr', 'review', false),
(399, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n399.jpg', '', 'ocr', 'review', false),
(400, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n400.jpg', '', 'ocr', 'review', false),
(401, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n401.jpg', '', 'ocr', 'review', false),
(402, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n402.jpg', 'PI, 4. — Inscripliun laudative et oblation de viandes cuites^', 'ocr', 'review', false),
(403, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n403.jpg', '■)

.■f

jt:-

■ /

I- ■'' , ■

■‘"v''Vjp

■M''V.

X

■ y

V ■»

i

■ i’rsJ

d:-

■\ f', 'ocr', 'review', false),
(404, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n404.jpg', 'PI. 3. \ — La niaison de V esprit.', 'ocr', 'review', false),
(405, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n405.jpg', '', 'ocr', 'review', false),
(406, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n406.jpg', '', 'ocr', 'review', false),
(407, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n407.jpg', '', 'ocr', 'review', false),
(408, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n408.jpg', 'I

i', 'ocr', 'review', false),
(409, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n409.jpg', '', 'ocr', 'review', false),
(410, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n410.jpg', 'K', 'ocr', 'review', false),
(411, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n411.jpg', '', 'ocr', 'review', false),
(412, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n412.jpg', '', 'ocr', 'review', false),
(413, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n413.jpg', '', 'ocr', 'review', false),
(414, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n414.jpg', '#"s* ;*;?feR!;i;,..s*- ■''■, .

''i^;'' ■

‘/CiA

. . .’.’•■■Jiy"

y-

r

''v.i\:

•''V'' ■'' v*
'' ''i. ;•■*'':

\

:’^(;i)U;M''.''/i)K''.V,''-''''''''y', 'ocr', 'review', false),
(415, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n415.jpg', 'DATE DUE

1

1

GAYLORD

PRINT ED IN U. S A .', 'ocr', 'review', false),
(416, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n416.jpg', '', 'ocr', 'review', false),
(417, null, 'https://archive.org/download/lerituelfunerair00dumo/page/n417.jpg', '', 'ocr', 'review', false)
) as v (page_no, page_label, image_url, content, source, status, has_han)
where b.url = 'https://archive.org/details/lerituelfunerair00dumo'
on conflict (book_id, page_no) do nothing;
commit;
