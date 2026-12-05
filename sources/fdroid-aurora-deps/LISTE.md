# Bibliothèques des APK F-Droid et Aurora : liste exacte (étape 1, 04/12/2026)

Méthode : dépendances d’exécution déclarées dans les sources de chaque version (variante « full », release ; tests, kapt/ksp, compileOnly et cibles non Android exclus), puis résolution transitive à partir des seules fiches POM de Maven Central et du dépôt Maven de Google, version la plus haute retenue comme Gradle. Variante Android des bibliothèques multiplateformes (artefact -android ou -jvm). Versions AndroidX corrigées par les fichiers META-INF/*.version des APK quand ils existent (F-Droid 1.12.1 et 1.15.6, Aurora 4.7.5 et 4.8.4) ; F-Droid 1.23.2 n’en contient pas : ses versions AndroidX sont alignées par groupe comme le fait Gradle. Taille des sources lue par requête HEAD, aucun -sources.jar téléchargé.

**Total : 467 couples bibliothèque/version distincts, dont 457 avec un fichier de sources publié ; taille estimée des sources : 80,03 Mo.** Par application : F-Droid 1.12.1 72, F-Droid 1.15.6 100, F-Droid 1.23.2 158, Aurora 4.7.5 152, Aurora 4.8.4 155.

| Bibliothèque | Version | Applications | Sources (taille) | Licence | Remarque |
|---|---|---|---|---|---|
| androidx.activity:activity-compose | 1.10.1 | F-Droid 1.23.2, Aurora 4.7.5 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.activity:activity-compose | 1.13.0 | Aurora 4.8.4 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.activity:activity-ktx | 1.10.1 | F-Droid 1.23.2, Aurora 4.7.5 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.activity:activity-ktx | 1.13.0 | Aurora 4.8.4 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.activity:activity | 1.1.0 | F-Droid 1.12.1 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.activity:activity | 1.10.1 | F-Droid 1.23.2, Aurora 4.7.5 | 0,06 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.activity:activity | 1.13.0 | Aurora 4.8.4 | 0,07 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.activity:activity | 1.2.3 | F-Droid 1.15.6 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.annotation:annotation-experimental | 1.0.0 | F-Droid 1.15.6 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.annotation:annotation-experimental | 1.4.1 | F-Droid 1.23.2, Aurora 4.7.5 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.annotation:annotation-experimental | 1.5.1 | Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.annotation:annotation-jvm | 1.10.0 | Aurora 4.8.4 | 0,07 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.annotation:annotation-jvm | 1.8.1 | F-Droid 1.23.2 | 0,07 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.annotation:annotation-jvm | 1.9.1 | Aurora 4.7.5 | 0,07 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.annotation:annotation | 1.1.0 | F-Droid 1.12.1 | 0,05 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.annotation:annotation | 1.2.0 | F-Droid 1.15.6 | 0,05 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.appcompat:appcompat-resources | 1.1.0 | F-Droid 1.12.1 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.appcompat:appcompat-resources | 1.3.0 | F-Droid 1.15.6 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.appcompat:appcompat-resources | 1.7.0 | F-Droid 1.23.2 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.appcompat:appcompat-resources | 1.7.1 | Aurora 4.7.5, Aurora 4.8.4 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.appcompat:appcompat | 1.1.0 | F-Droid 1.12.1 | 0,45 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.appcompat:appcompat | 1.3.0 | F-Droid 1.15.6 | 0,46 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.appcompat:appcompat | 1.7.0 | F-Droid 1.23.2 | 0,50 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.appcompat:appcompat | 1.7.1 | Aurora 4.7.5, Aurora 4.8.4 | 0,50 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.arch.core:core-common | 2.1.0 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.arch.core:core-common | 2.2.0 | F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.arch.core:core-runtime | 2.1.0 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.arch.core:core-runtime | 2.2.0 | F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.asynclayoutinflater:asynclayoutinflater | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.autofill:autofill | 1.0.0 | F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.biometric:biometric | 1.1.0 | Aurora 4.8.4 | 0,05 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.browser:browser | 1.10.0 | Aurora 4.8.4 | 0,15 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.browser:browser | 1.9.0 | Aurora 4.7.5 | 0,15 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.cardview:cardview | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.collection:collection-jvm | 1.4.2 | Aurora 4.8.4 | 0,24 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.collection:collection-jvm | 1.4.4 | F-Droid 1.23.2 | 0,25 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.collection:collection-jvm | 1.5.0 | Aurora 4.7.5 | 0,29 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.collection:collection-ktx | 1.2.0 | F-Droid 1.23.2 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.collection:collection-ktx | 1.4.2 | Aurora 4.7.5, Aurora 4.8.4 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.collection:collection | 1.1.0 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.animation:animation-android | 1.12.0-beta01 | Aurora 4.8.4 | 0,12 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.animation:animation-android | 1.7.8 | F-Droid 1.23.2 | 0,07 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.animation:animation-android | 1.8.3 | Aurora 4.7.5 | 0,08 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.animation:animation-core-android | 1.12.0-beta01 | Aurora 4.8.4 | 0,12 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.animation:animation-core-android | 1.7.8 | F-Droid 1.23.2 | 0,11 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.animation:animation-core-android | 1.8.3 | Aurora 4.7.5 | 0,11 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.foundation:foundation-android | 1.12.0-beta01 | Aurora 4.8.4 | 1,24 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.foundation:foundation-android | 1.7.8 | F-Droid 1.23.2 | 0,88 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.foundation:foundation-android | 1.8.3 | Aurora 4.7.5 | 0,95 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.foundation:foundation-layout-android | 1.12.0-beta01 | Aurora 4.8.4 | 0,16 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.foundation:foundation-layout-android | 1.7.8 | F-Droid 1.23.2 | 0,10 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.foundation:foundation-layout-android | 1.8.3 | Aurora 4.7.5 | 0,10 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.material3.adaptive:adaptive-android | 1.3.0-rc01 | Aurora 4.8.4 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.material3.adaptive:adaptive-layout-android | 1.3.0-rc01 | Aurora 4.8.4 | 0,10 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.material3.adaptive:adaptive-navigation-android | 1.3.0-rc01 | Aurora 4.8.4 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.material3:material3-android | 1.3.1 | F-Droid 1.23.2 | 0,51 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.material3:material3-android | 1.3.2 | Aurora 4.7.5 | 0,51 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.material3:material3-android | 1.5.0-alpha24 | Aurora 4.8.4 | 0,88 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.material3:material3-ripple-android | 1.5.0-alpha24 | Aurora 4.8.4 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.material:material-icons-core-android | 1.7.8 | F-Droid 1.23.2, Aurora 4.7.5 | 0,28 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.material:material-icons-extended-android | 1.7.8 | F-Droid 1.23.2 | 12,09 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.material:material-ripple-android | 1.12.0-beta01 | Aurora 4.8.4 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.material:material-ripple-android | 1.7.8 | F-Droid 1.23.2 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.material:material-ripple-android | 1.8.3 | Aurora 4.7.5 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.runtime:runtime-android | 1.12.0-beta01 | Aurora 4.8.4 | 0,58 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.runtime:runtime-android | 1.7.8 | F-Droid 1.23.2 | 0,38 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.runtime:runtime-android | 1.8.3 | Aurora 4.7.5 | 0,43 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.runtime:runtime-annotation-android | 1.12.0-beta01 | Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.runtime:runtime-livedata | 1.12.0-beta01 | Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.runtime:runtime-retain-android | 1.12.0-beta01 | Aurora 4.8.4 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.runtime:runtime-saveable-android | 1.12.0-beta01 | Aurora 4.8.4 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.runtime:runtime-saveable-android | 1.7.8 | F-Droid 1.23.2 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.runtime:runtime-saveable-android | 1.8.3 | Aurora 4.7.5 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-android | 1.12.0-beta01 | Aurora 4.8.4 | 1,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-android | 1.7.8 | F-Droid 1.23.2 | 0,78 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-android | 1.8.3 | Aurora 4.7.5 | 0,88 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-geometry-android | 1.12.0-beta01 | Aurora 4.8.4 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-geometry-android | 1.7.8 | F-Droid 1.23.2 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-geometry-android | 1.8.3 | Aurora 4.7.5 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-graphics-android | 1.12.0-beta01 | Aurora 4.8.4 | 0,28 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-graphics-android | 1.7.8 | F-Droid 1.23.2 | 0,25 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-graphics-android | 1.8.3 | Aurora 4.7.5 | 0,26 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-text-android | 1.12.0-beta01 | Aurora 4.8.4 | 0,35 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-text-android | 1.7.8 | F-Droid 1.23.2 | 0,33 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-text-android | 1.8.3 | Aurora 4.7.5 | 0,34 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-tooling-preview-android | 1.12.0-beta01 | Aurora 4.8.4 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-tooling-preview-android | 1.7.8 | F-Droid 1.23.2 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-tooling-preview-android | 1.8.3 | Aurora 4.7.5 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-unit-android | 1.12.0-beta01 | Aurora 4.8.4 | 0,05 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-unit-android | 1.7.8 | F-Droid 1.23.2 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-unit-android | 1.8.3 | Aurora 4.7.5 | 0,05 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-util-android | 1.12.0-beta01 | Aurora 4.8.4 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-util-android | 1.7.8 | F-Droid 1.23.2 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.compose.ui:ui-util-android | 1.8.3 | Aurora 4.7.5 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.concurrent:concurrent-futures-ktx | 1.1.0 | F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.concurrent:concurrent-futures | 1.1.0 | F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.constraintlayout:constraintlayout-core | 1.1.1 | F-Droid 1.23.2, Aurora 4.8.4 | 0,36 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.constraintlayout:constraintlayout-solver | 1.1.3 | F-Droid 1.12.1 | **aucune publiée** | The Apache Software License, Version 2.0 |  |
| androidx.constraintlayout:constraintlayout-solver | 2.0.1 | F-Droid 1.15.6, Aurora 4.7.5 | **aucune publiée** | The Apache Software License, Version 2.0 |  |
| androidx.constraintlayout:constraintlayout | 1.1.3 | F-Droid 1.12.1 | **aucune publiée** | The Apache Software License, Version 2.0 |  |
| androidx.constraintlayout:constraintlayout | 2.0.1 | F-Droid 1.15.6, Aurora 4.7.5 | **aucune publiée** | The Apache Software License, Version 2.0 |  |
| androidx.constraintlayout:constraintlayout | 2.2.1 | F-Droid 1.23.2, Aurora 4.8.4 | 0,30 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.coordinatorlayout:coordinatorlayout | 1.1.0 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.core:core-ktx | 1.15.0 | F-Droid 1.23.2 | 0,07 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.core:core-ktx | 1.16.0 | Aurora 4.7.5 | 0,07 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.core:core-ktx | 1.19.0 | Aurora 4.8.4 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.core:core-viewtree | 1.0.0 | F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.core:core | 1.1.0 | F-Droid 1.12.1 | 0,59 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.core:core | 1.15.0 | F-Droid 1.23.2 | 0,95 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.core:core | 1.16.0 | Aurora 4.7.5 | 0,97 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.core:core | 1.19.0 | Aurora 4.8.4 | 1,08 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.core:core | 1.5.0 | F-Droid 1.15.6 | 0,73 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.cursoradapter:cursoradapter | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.customview:customview-poolingcontainer | 1.0.0 | F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.customview:customview | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.customview:customview | 1.1.0 | F-Droid 1.23.2, Aurora 4.7.5 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.customview:customview | 1.2.0 | Aurora 4.8.4 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.databinding:viewbinding | 8.12.0 | Aurora 4.7.5 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 | lue dans l’APK |
| androidx.documentfile:documentfile | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2, Aurora 4.7.5 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.drawerlayout:drawerlayout | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.drawerlayout:drawerlayout | 1.1.1 | F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.dynamicanimation:dynamicanimation | 1.0.0 | F-Droid 1.15.6, F-Droid 1.23.2, Aurora 4.7.5 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.dynamicanimation:dynamicanimation | 1.1.0 | Aurora 4.8.4 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.emoji2:emoji2-views-helper | 1.3.0 | F-Droid 1.23.2 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.emoji2:emoji2-views-helper | 1.4.0 | Aurora 4.7.5, Aurora 4.8.4 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.emoji2:emoji2 | 1.3.0 | F-Droid 1.23.2 | 0,06 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.emoji2:emoji2 | 1.4.0 | Aurora 4.7.5, Aurora 4.8.4 | 0,06 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.exifinterface:exifinterface | 1.2.0 | F-Droid 1.15.6 | 0,06 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.exifinterface:exifinterface | 1.3.6 | F-Droid 1.23.2 | 0,06 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.exifinterface:exifinterface | 1.4.1 | Aurora 4.7.5 | 0,07 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.exifinterface:exifinterface | 1.4.2 | Aurora 4.8.4 | 0,07 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.fragment:fragment-ktx | 1.3.6 | Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.fragment:fragment-ktx | 1.6.1 | F-Droid 1.23.2 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.fragment:fragment-ktx | 1.6.2 | Aurora 4.7.5 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.fragment:fragment | 1.2.4 | F-Droid 1.12.1 | 0,15 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.fragment:fragment | 1.3.4 | F-Droid 1.15.6 | 0,18 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.fragment:fragment | 1.5.4 | Aurora 4.8.4 | 0,19 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.fragment:fragment | 1.6.1 | F-Droid 1.23.2 | 0,19 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.fragment:fragment | 1.6.2 | Aurora 4.7.5 | 0,19 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.graphics:graphics-path | 1.0.1 | F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.graphics:graphics-shapes-android | 1.0.1 | Aurora 4.8.4 | 0,05 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.gridlayout:gridlayout | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.hilt:hilt-common | 1.2.0 | Aurora 4.7.5 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.hilt:hilt-common | 1.4.0 | Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.hilt:hilt-lifecycle-viewmodel-compose | 1.4.0 | Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.hilt:hilt-lifecycle-viewmodel | 1.4.0 | Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.hilt:hilt-navigation-compose | 1.2.0 | Aurora 4.7.5 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.hilt:hilt-navigation | 1.2.0 | Aurora 4.7.5 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.hilt:hilt-work | 1.2.0 | Aurora 4.7.5 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.hilt:hilt-work | 1.4.0 | Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.interpolator:interpolator | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.legacy:legacy-support-core-ui | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.legacy:legacy-support-core-utils | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2, Aurora 4.7.5 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.legacy:legacy-support-v4 | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 | lue dans l’APK |
| androidx.lifecycle:lifecycle-common-java8 | 2.11.0 | Aurora 4.8.4 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.lifecycle:lifecycle-common-java8 | 2.8.7 | F-Droid 1.23.2 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.lifecycle:lifecycle-common-java8 | 2.9.2 | Aurora 4.7.5 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.lifecycle:lifecycle-common-jvm | 2.11.0 | Aurora 4.8.4 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-common-jvm | 2.8.7 | F-Droid 1.23.2 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-common-jvm | 2.9.2 | Aurora 4.7.5 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-common | 2.2.0 | F-Droid 1.12.1 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-common | 2.3.1 | F-Droid 1.15.6 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-livedata-core-ktx | 2.11.0 | Aurora 4.8.4 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-livedata-core-ktx | 2.8.7 | F-Droid 1.23.2 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-livedata-core-ktx | 2.9.2 | Aurora 4.7.5 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-livedata-core | 2.11.0 | Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-livedata-core | 2.2.0 | F-Droid 1.12.1 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-livedata-core | 2.3.1 | F-Droid 1.15.6 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-livedata-core | 2.8.7 | F-Droid 1.23.2 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-livedata-core | 2.9.2 | Aurora 4.7.5 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-livedata-ktx | 2.11.0 | Aurora 4.8.4 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-livedata-ktx | 2.8.7 | F-Droid 1.23.2 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-livedata | 2.1.0 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-livedata | 2.11.0 | Aurora 4.8.4 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-livedata | 2.8.7 | F-Droid 1.23.2 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-livedata | 2.9.2 | Aurora 4.7.5 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-process | 2.11.0 | Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-process | 2.8.7 | F-Droid 1.23.2 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.lifecycle:lifecycle-process | 2.9.2 | Aurora 4.7.5 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-runtime-android | 2.11.0 | Aurora 4.8.4 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-runtime-android | 2.8.7 | F-Droid 1.23.2 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.lifecycle:lifecycle-runtime-android | 2.9.2 | Aurora 4.7.5 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.lifecycle:lifecycle-runtime-compose-android | 2.11.0 | Aurora 4.8.4 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-runtime-compose-android | 2.8.7 | F-Droid 1.23.2 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.lifecycle:lifecycle-runtime-compose-android | 2.9.2 | Aurora 4.7.5 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.lifecycle:lifecycle-runtime-ktx-android | 2.11.0 | Aurora 4.8.4 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-runtime-ktx-android | 2.8.7 | F-Droid 1.23.2 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.lifecycle:lifecycle-runtime-ktx-android | 2.9.2 | Aurora 4.7.5 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.lifecycle:lifecycle-runtime | 2.2.0 | F-Droid 1.12.1 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-runtime | 2.3.1 | F-Droid 1.15.6 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-service | 2.1.0 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-service | 2.11.0 | Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-service | 2.8.7 | F-Droid 1.23.2 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.lifecycle:lifecycle-service | 2.9.2 | Aurora 4.7.5 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-viewmodel-android | 2.11.0 | Aurora 4.8.4 | 0,05 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-viewmodel-android | 2.9.2 | Aurora 4.7.5 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.lifecycle:lifecycle-viewmodel-compose-android | 2.11.0 | Aurora 4.8.4 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-viewmodel-compose-android | 2.9.2 | Aurora 4.7.5 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.lifecycle:lifecycle-viewmodel-compose | 2.8.7 | F-Droid 1.23.2 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.lifecycle:lifecycle-viewmodel-compose | 2.9.2 | Aurora 4.7.5 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-viewmodel-ktx | 2.11.0 | Aurora 4.8.4 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-viewmodel-ktx | 2.8.7 | F-Droid 1.23.2 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.lifecycle:lifecycle-viewmodel-ktx | 2.9.2 | Aurora 4.7.5 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-viewmodel-navigation3-android | 2.11.0 | Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-viewmodel-savedstate-android | 2.11.0 | Aurora 4.8.4 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-viewmodel-savedstate-android | 2.9.2 | Aurora 4.7.5 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.lifecycle:lifecycle-viewmodel-savedstate | 2.11.0 | Aurora 4.8.4 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-viewmodel-savedstate | 2.2.0 | F-Droid 1.12.1 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-viewmodel-savedstate | 2.3.1 | F-Droid 1.15.6 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-viewmodel-savedstate | 2.8.7 | F-Droid 1.23.2 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.lifecycle:lifecycle-viewmodel | 2.2.0 | F-Droid 1.12.1 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-viewmodel | 2.3.1 | F-Droid 1.15.6 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.lifecycle:lifecycle-viewmodel | 2.8.7 | F-Droid 1.23.2 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.loader:loader | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.localbroadcastmanager:localbroadcastmanager | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2, Aurora 4.7.5 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.media:media | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,15 Mo (Google) | The Apache Software License, Version 2.0 | lue dans l’APK |
| androidx.navigation3:navigation3-runtime-android | 1.1.4 | Aurora 4.8.4 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.navigation3:navigation3-ui-android | 1.1.4 | Aurora 4.8.4 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.navigation:navigation-common-android | 2.9.3 | Aurora 4.7.5 | 0,12 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.navigation:navigation-compose-android | 2.9.3 | Aurora 4.7.5 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.navigation:navigation-fragment-ktx | 2.9.3 | Aurora 4.7.5 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.navigation:navigation-fragment | 2.9.3 | Aurora 4.7.5 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.navigation:navigation-runtime-android | 2.9.3 | Aurora 4.7.5 | 0,07 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.navigation:navigation-ui-ktx | 2.9.3 | Aurora 4.7.5 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.navigation:navigation-ui | 2.9.3 | Aurora 4.7.5 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.navigationevent:navigationevent-android | 1.1.2 | Aurora 4.8.4 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.navigationevent:navigationevent-compose-android | 1.1.2 | Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.paging:paging-common-android | 3.5.0 | Aurora 4.8.4 | 0,17 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.paging:paging-common-desktop | 3.5.0 | Aurora 4.8.4 | 0,17 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.paging:paging-common-ktx | 3.5.0 | Aurora 4.8.4 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.paging:paging-compose-android | 3.5.0 | Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.paging:paging-runtime | 3.5.0 | Aurora 4.8.4 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.palette:palette | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.preference:preference-ktx | 1.2.1 | F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.preference:preference | 1.1.1 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,11 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.preference:preference | 1.2.1 | F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,11 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.print:print | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2, Aurora 4.7.5 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.profileinstaller:profileinstaller | 1.4.0 | F-Droid 1.23.2 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.profileinstaller:profileinstaller | 1.4.1 | Aurora 4.7.5, Aurora 4.8.4 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.recyclerview:recyclerview | 1.1.0 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,30 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.recyclerview:recyclerview | 1.2.1 | Aurora 4.8.4 | 0,32 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.recyclerview:recyclerview | 1.3.1 | Aurora 4.7.5 | 0,33 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.recyclerview:recyclerview | 1.4.0 | F-Droid 1.23.2 | 0,34 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.resourceinspection:resourceinspection-annotation | 1.0.1 | F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.room:room-common-jvm | 2.8.4 | Aurora 4.8.4 | 0,07 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.room:room-common | 2.2.5 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.room:room-common | 2.6.1 | F-Droid 1.23.2, Aurora 4.7.5 | 0,06 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.room:room-ktx | 2.6.1 | F-Droid 1.23.2, Aurora 4.7.5 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.room:room-ktx | 2.8.4 | Aurora 4.8.4 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.room:room-paging-android | 2.8.4 | Aurora 4.8.4 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.room:room-runtime-android | 2.8.4 | Aurora 4.8.4 | 0,19 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.room:room-runtime | 2.2.5 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,07 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.room:room-runtime | 2.6.1 | F-Droid 1.23.2, Aurora 4.7.5 | 0,09 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.savedstate:savedstate-android | 1.3.1 | Aurora 4.7.5 | 0,06 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.savedstate:savedstate-android | 1.4.0 | Aurora 4.8.4 | 0,06 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.savedstate:savedstate-compose-android | 1.3.1 | Aurora 4.7.5 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 | version alignée AndroidX |
| androidx.savedstate:savedstate-compose-android | 1.4.0 | Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.savedstate:savedstate-ktx | 1.2.1 | F-Droid 1.23.2 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.savedstate:savedstate-ktx | 1.3.1 | Aurora 4.7.5 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.savedstate:savedstate-ktx | 1.4.0 | Aurora 4.8.4 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.savedstate:savedstate | 1.0.0 | F-Droid 1.12.1 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.savedstate:savedstate | 1.1.0 | F-Droid 1.15.6 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.savedstate:savedstate | 1.2.1 | F-Droid 1.23.2 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.slidingpanelayout:slidingpanelayout | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.slidingpanelayout:slidingpanelayout | 1.2.0 | F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.sqlite:sqlite-android | 2.6.2 | Aurora 4.8.4 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.sqlite:sqlite-framework-android | 2.6.2 | Aurora 4.8.4 | 0,03 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.sqlite:sqlite-framework | 2.1.0 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.sqlite:sqlite-framework | 2.4.0 | F-Droid 1.23.2, Aurora 4.7.5 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.sqlite:sqlite | 2.1.0 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.sqlite:sqlite | 2.4.0 | F-Droid 1.23.2, Aurora 4.7.5 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.startup:startup-runtime | 1.1.1 | F-Droid 1.23.2 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.startup:startup-runtime | 1.2.0 | Aurora 4.7.5, Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.swiperefreshlayout:swiperefreshlayout | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.swiperefreshlayout:swiperefreshlayout | 1.1.0 | Aurora 4.7.5 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.tracing:tracing-ktx | 1.2.0 | F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.tracing:tracing | 1.0.0 | F-Droid 1.15.6 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.tracing:tracing | 1.2.0 | F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.transition:transition | 1.2.0 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,13 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.transition:transition | 1.5.0 | F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,13 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.vectordrawable:vectordrawable-animated | 1.1.0 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.vectordrawable:vectordrawable | 1.1.0 | F-Droid 1.12.1, F-Droid 1.15.6, Aurora 4.7.5, Aurora 4.8.4 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.vectordrawable:vectordrawable | 1.2.0 | F-Droid 1.23.2 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.versionedparcelable:versionedparcelable | 1.1.0 | F-Droid 1.12.1 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.versionedparcelable:versionedparcelable | 1.1.1 | F-Droid 1.15.6, F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,02 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.viewpager2:viewpager2 | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2, Aurora 4.8.4 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.viewpager2:viewpager2 | 1.1.0 | Aurora 4.7.5 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.viewpager:viewpager | 1.0.0 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,04 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.window:window-core-android | 1.5.0 | Aurora 4.8.4 | 0,01 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.window:window | 1.0.0 | F-Droid 1.23.2, Aurora 4.7.5 | 0,07 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.window:window | 1.5.0 | Aurora 4.8.4 | 0,22 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.work:work-runtime-ktx | 2.10.3 | Aurora 4.7.5 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.work:work-runtime-ktx | 2.11.2 | Aurora 4.8.4 | 0,00 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.work:work-runtime | 2.10.0 | F-Droid 1.23.2 | 0,30 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.work:work-runtime | 2.10.3 | Aurora 4.7.5 | 0,30 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.work:work-runtime | 2.11.2 | Aurora 4.8.4 | 0,29 Mo (Google) | The Apache Software License, Version 2.0 |  |
| androidx.work:work-runtime | 2.4.0 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,25 Mo (Google) | The Apache Software License, Version 2.0 |  |
| cc.mvdan.accesspoint:library | 0.2.0 | F-Droid 1.12.1 | — | — | INTROUVABLE |
| ch.acra:acra-core | 5.12.0 | F-Droid 1.23.2 | 0,12 Mo | Apache-2.0 |  |
| ch.acra:acra-dialog | 5.12.0 | F-Droid 1.23.2 | 0,01 Mo | Apache-2.0 |  |
| ch.acra:acra-mail | 5.12.0 | F-Droid 1.23.2 | 0,01 Mo | Apache-2.0 |  |
| ch.acra:acra | 4.9.1 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,14 Mo | Apache 2 |  |
| com.airbnb.android:epoxy-annotations | 5.1.4 | Aurora 4.7.5 | 0,01 Mo | Apache-2.0 |  |
| com.airbnb.android:epoxy | 5.1.4 | Aurora 4.7.5 | 0,14 Mo | Apache-2.0 |  |
| com.ashokvarma.android:bottom-navigation-bar | 2.0.5 | F-Droid 1.12.1 | 0,03 Mo | The Apache Software License, Version 2.0 |  |
| com.auroraoss:gplayapi | 3.5.6 | Aurora 4.7.5 | 1,30 Mo | GNU GENERAL PUBLIC LICENSE, Version 3 |  |
| com.auroraoss:gplayapi | 3.6.4 | Aurora 4.8.4 | 0,25 Mo | GNU GENERAL PUBLIC LICENSE, Version 3 |  |
| com.facebook.shimmer:shimmer | 0.5.0 | Aurora 4.7.5 | 0,01 Mo | BSD 2-Clause License |  |
| com.fasterxml.jackson.core:jackson-annotations | 2.11.1 | F-Droid 1.12.1 | 0,07 Mo | The Apache Software License, Version 2.0 |  |
| com.fasterxml.jackson.core:jackson-annotations | 2.11.4 | F-Droid 1.15.6 | 0,08 Mo | The Apache Software License, Version 2.0 |  |
| com.fasterxml.jackson.core:jackson-core | 2.11.1 | F-Droid 1.12.1 | 0,37 Mo | The Apache Software License, Version 2.0 |  |
| com.fasterxml.jackson.core:jackson-core | 2.11.4 | F-Droid 1.15.6 | 0,37 Mo | The Apache Software License, Version 2.0 |  |
| com.fasterxml.jackson.core:jackson-databind | 2.11.1 | F-Droid 1.12.1 | 1,06 Mo | The Apache Software License, Version 2.0 |  |
| com.fasterxml.jackson.core:jackson-databind | 2.11.4 | F-Droid 1.15.6 | 1,06 Mo | The Apache Software License, Version 2.0 |  |
| com.github.bumptech.glide:annotations | 4.12.0 | F-Droid 1.15.6 | 0,01 Mo | Simplified BSD License; The Apache Software License, Version 2.0 |  |
| com.github.bumptech.glide:annotations | 5.0.0-rc01 | F-Droid 1.23.2 | 0,01 Mo | Simplified BSD License; The Apache Software License, Version 2.0 |  |
| com.github.bumptech.glide:compose | 1.0.0-beta01 | F-Droid 1.23.2 | 0,02 Mo | Simplified BSD License; The Apache Software License, Version 2.0 |  |
| com.github.bumptech.glide:disklrucache | 4.12.0 | F-Droid 1.15.6 | 0,01 Mo | Simplified BSD License; The Apache Software License, Version 2.0 |  |
| com.github.bumptech.glide:disklrucache | 5.0.0-rc01 | F-Droid 1.23.2 | 0,01 Mo | Simplified BSD License; The Apache Software License, Version 2.0 |  |
| com.github.bumptech.glide:gifdecoder | 4.12.0 | F-Droid 1.15.6 | 0,02 Mo | Simplified BSD License; The Apache Software License, Version 2.0 |  |
| com.github.bumptech.glide:gifdecoder | 5.0.0-rc01 | F-Droid 1.23.2 | 0,02 Mo | Simplified BSD License; The Apache Software License, Version 2.0 |  |
| com.github.bumptech.glide:glide | 4.12.0 | F-Droid 1.15.6 | 0,43 Mo | Simplified BSD License; The Apache Software License, Version 2.0 |  |
| com.github.bumptech.glide:glide | 5.0.0-rc01 | F-Droid 1.23.2 | 0,45 Mo | Simplified BSD License; The Apache Software License, Version 2.0 |  |
| com.github.bumptech.glide:ktx | 1.0.0-beta01 | F-Droid 1.23.2 | 0,01 Mo | Simplified BSD License; The Apache Software License, Version 2.0 |  |
| com.github.bumptech.glide:recyclerview-integration | 5.0.0-rc01 | F-Droid 1.23.2 | 0,00 Mo | Simplified BSD License; The Apache Software License, Version 2.0 |  |
| com.github.tony19:logback-android | 3.0.0 | F-Droid 1.23.2 | 0,55 Mo | The Apache License, Version 2.0 |  |
| com.github.topjohnwu.libsu:core | 6.0.0 | Aurora 4.7.5, Aurora 4.8.4 | — | — | INTROUVABLE |
| com.google.accompanist:accompanist-drawablepainter | 0.36.0 | F-Droid 1.23.2 | 0,00 Mo | The Apache Software License, Version 2.0 |  |
| com.google.accompanist:accompanist-drawablepainter | 0.37.3 | Aurora 4.7.5, Aurora 4.8.4 | 0,00 Mo | The Apache Software License, Version 2.0 |  |
| com.google.android.material:material | 1.1.0 | F-Droid 1.12.1 | 0,53 Mo (Google) | The Apache Software License, Version 2.0 |  |
| com.google.android.material:material | 1.12.0 | F-Droid 1.23.2, Aurora 4.7.5 | 1,20 Mo (Google) | The Apache Software License, Version 2.0 |  |
| com.google.android.material:material | 1.14.0 | Aurora 4.8.4 | 1,36 Mo (Google) | The Apache Software License, Version 2.0 |  |
| com.google.android.material:material | 1.3.0 | F-Droid 1.15.6 | 0,79 Mo (Google) | The Apache Software License, Version 2.0 |  |
| com.google.auto.service:auto-service-annotations | 1.1.1 | F-Droid 1.23.2 | 0,00 Mo | Apache 2.0 |  |
| com.google.auto.service:auto-service | 1.1.1 | F-Droid 1.23.2 | 0,01 Mo | Apache 2.0 |  |
| com.google.auto:auto-common | 1.2.1 | F-Droid 1.23.2 | 0,05 Mo | Apache 2.0 |  |
| com.google.code.findbugs:jsr305 | 3.0.2 | F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,02 Mo | The Apache Software License, Version 2.0 |  |
| com.google.code.gson:gson | 2.13.1 | Aurora 4.7.5 | 0,21 Mo | Apache-2.0 |  |
| com.google.code.gson:gson | 2.14.0 | Aurora 4.8.4 | 0,21 Mo | Apache-2.0 |  |
| com.google.dagger:dagger-android | 2.57 | Aurora 4.7.5 | 0,02 Mo | Apache 2.0 |  |
| com.google.dagger:dagger-android | 2.60.1 | Aurora 4.8.4 | 0,02 Mo | Apache 2.0 |  |
| com.google.dagger:dagger-lint-aar | 2.57 | Aurora 4.7.5 | **aucune publiée** | Apache 2.0 |  |
| com.google.dagger:dagger-lint-aar | 2.60.1 | Aurora 4.8.4 | **aucune publiée** | Apache 2.0 |  |
| com.google.dagger:hilt-android | 2.57 | Aurora 4.7.5 | 0,11 Mo | Apache 2.0 |  |
| com.google.dagger:hilt-android | 2.60.1 | Aurora 4.8.4 | 0,11 Mo | Apache 2.0 |  |
| com.google.dagger:hilt-core | 2.57 | Aurora 4.7.5 | 0,03 Mo | Apache 2.0 |  |
| com.google.dagger:hilt-core | 2.60.1 | Aurora 4.8.4 | 0,03 Mo | Apache 2.0 |  |
| com.google.errorprone:error_prone_annotations | 2.28.0 | F-Droid 1.23.2 | 0,04 Mo | Apache 2.0 |  |
| com.google.errorprone:error_prone_annotations | 2.38.0 | Aurora 4.7.5 | 0,04 Mo | Apache 2.0 |  |
| com.google.errorprone:error_prone_annotations | 2.48.0 | Aurora 4.8.4 | 0,04 Mo | Apache 2.0 |  |
| com.google.guava:failureaccess | 1.0.2 | F-Droid 1.23.2 | 0,00 Mo | The Apache Software License, Version 2.0 |  |
| com.google.guava:guava | 33.3.1-android | F-Droid 1.23.2 | 1,83 Mo | Apache License, Version 2.0 |  |
| com.google.guava:listenablefuture | 1.0 | F-Droid 1.12.1, F-Droid 1.15.6, Aurora 4.7.5, Aurora 4.8.4 | 0,00 Mo | The Apache Software License, Version 2.0 |  |
| com.google.guava:listenablefuture | 9999.0-empty-to-avoid-conflict-with-guava | F-Droid 1.23.2 | **aucune publiée** | The Apache Software License, Version 2.0 |  |
| com.google.j2objc:j2objc-annotations | 3.0.0 | F-Droid 1.23.2 | 0,02 Mo | Apache License, Version 2.0 |  |
| com.google.protobuf:protobuf-javalite | 4.31.1 | Aurora 4.7.5 | 0,47 Mo | BSD-3-Clause |  |
| com.google.protobuf:protobuf-javalite | 4.35.1 | Aurora 4.8.4 | 0,46 Mo | BSD-3-Clause |  |
| com.google.zxing:core | 3.3.3 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2 | 0,47 Mo | The Apache Software License, Version 2.0 |  |
| com.hannesdorfmann:adapterdelegates3 | 3.0.1 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,01 Mo | The Apache Software License, Version 2.0 |  |
| com.hannesdorfmann:adapterdelegates4 | 4.3.2 | F-Droid 1.23.2 | 0,01 Mo | The Apache Software License, Version 2.0 |  |
| com.jakewharton:process-phoenix | 3.0.0 | Aurora 4.7.5, Aurora 4.8.4 | 0,00 Mo | The Apache Software License, Version 2.0 |  |
| com.journeyapps:zxing-android-embedded | 4.3.0 | F-Droid 1.23.2 | 0,08 Mo | The Apache License, Version 2.0 |  |
| com.nostra13.universalimageloader:universal-image-loader | 1.9.5 | F-Droid 1.12.1 | 0,14 Mo | The Apache Software License, Version 2.0 |  |
| com.squareup.okhttp3:okhttp-android | 5.1.0 | Aurora 4.7.5 | 0,40 Mo | The Apache Software License, Version 2.0 |  |
| com.squareup.okhttp3:okhttp-android | 5.4.0 | Aurora 4.8.4 | 0,40 Mo | The Apache Software License, Version 2.0 |  |
| com.squareup.okhttp3:okhttp | 4.12.0 | F-Droid 1.23.2 | 0,37 Mo | The Apache Software License, Version 2.0 |  |
| com.squareup.okhttp3:okhttp | 4.9.3 | F-Droid 1.15.6 | 0,36 Mo | The Apache Software License, Version 2.0 |  |
| com.squareup.okio:okio-jvm | 3.15.0 | Aurora 4.7.5 | 0,19 Mo | The Apache Software License, Version 2.0 |  |
| com.squareup.okio:okio-jvm | 3.17.0 | Aurora 4.8.4 | 0,19 Mo | The Apache Software License, Version 2.0 |  |
| com.squareup.okio:okio-jvm | 3.6.0 | F-Droid 1.23.2 | 0,17 Mo | The Apache Software License, Version 2.0 |  |
| com.squareup.okio:okio | 2.8.0 | F-Droid 1.15.6 | 0,11 Mo | The Apache Software License, Version 2.0 |  |
| commons-io:commons-io | 2.6 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2 | 0,28 Mo | Apache License, Version 2.0 |  |
| commons-net:commons-net | 3.6 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2 | 0,44 Mo | Apache License, Version 2.0 |  |
| dev.rikka.shizuku:aidl | 13.1.5 | Aurora 4.7.5, Aurora 4.8.4 | 0,01 Mo | MIT License |  |
| dev.rikka.shizuku:api | 13.1.5 | Aurora 4.7.5, Aurora 4.8.4 | 0,01 Mo | MIT License |  |
| dev.rikka.shizuku:provider | 13.1.5 | Aurora 4.7.5, Aurora 4.8.4 | 0,00 Mo | MIT License |  |
| dev.rikka.shizuku:shared | 13.1.5 | Aurora 4.7.5, Aurora 4.8.4 | 0,00 Mo | MIT License |  |
| dev.rikka.tools.refine:runtime | 4.4.0 | Aurora 4.7.5, Aurora 4.8.4 | 0,00 Mo | MIT License |  |
| info.guardianproject.netcipher:netcipher | 2.0.0-beta1 | F-Droid 1.12.1 | — | — | INTROUVABLE |
| info.guardianproject.netcipher:netcipher | 2.2.0-alpha | F-Droid 1.15.6, F-Droid 1.23.2 | 0,04 Mo | The Apache Software License, Version 2.0 |  |
| info.guardianproject.panic:panic | 1.0 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2 | 0,01 Mo | GNU Lesser General Public License, version 2.1 or newer (LGPLv2.1+) |  |
| io.coil-kt.coil3:coil-android | 3.3.0 | Aurora 4.7.5 | 0,00 Mo | The Apache License, Version 2.0 |  |
| io.coil-kt.coil3:coil-android | 3.5.0 | Aurora 4.8.4 | 0,00 Mo | The Apache License, Version 2.0 |  |
| io.coil-kt.coil3:coil-compose-android | 3.3.0 | Aurora 4.7.5 | 0,01 Mo | The Apache License, Version 2.0 |  |
| io.coil-kt.coil3:coil-compose-android | 3.5.0 | Aurora 4.8.4 | 0,01 Mo | The Apache License, Version 2.0 |  |
| io.coil-kt.coil3:coil-compose-core-android | 3.3.0 | Aurora 4.7.5 | 0,03 Mo | The Apache License, Version 2.0 |  |
| io.coil-kt.coil3:coil-compose-core-android | 3.5.0 | Aurora 4.8.4 | 0,03 Mo | The Apache License, Version 2.0 |  |
| io.coil-kt.coil3:coil-core-android | 3.3.0 | Aurora 4.7.5 | 0,13 Mo | The Apache License, Version 2.0 |  |
| io.coil-kt.coil3:coil-core-android | 3.5.0 | Aurora 4.8.4 | 0,14 Mo | The Apache License, Version 2.0 |  |
| io.coil-kt.coil3:coil-core-jvm | 3.3.0 | Aurora 4.7.5 | 0,09 Mo | The Apache License, Version 2.0 |  |
| io.coil-kt.coil3:coil-network-core-android | 3.5.0 | Aurora 4.8.4 | 0,01 Mo | The Apache License, Version 2.0 |  |
| io.coil-kt.coil3:coil-network-core-jvm | 3.3.0 | Aurora 4.7.5 | 0,01 Mo | The Apache License, Version 2.0 |  |
| io.coil-kt.coil3:coil-network-okhttp-android | 3.5.0 | Aurora 4.8.4 | 0,00 Mo | The Apache License, Version 2.0 |  |
| io.coil-kt.coil3:coil-network-okhttp-jvm | 3.3.0 | Aurora 4.7.5 | 0,00 Mo | The Apache License, Version 2.0 |  |
| io.github.microutils:kotlin-logging-jvm | 2.1.21 | F-Droid 1.15.6, F-Droid 1.23.2 | 0,01 Mo | The Apache Software License, Version 2.0 |  |
| io.ktor:ktor-client-core-jvm | 2.0.0 | F-Droid 1.15.6 | 0,09 Mo | The Apache Software License, Version 2.0 |  |
| io.ktor:ktor-client-core-jvm | 2.3.12 | F-Droid 1.23.2 | 0,11 Mo | The Apache Software License, Version 2.0 |  |
| io.ktor:ktor-client-okhttp-jvm | 2.0.0 | F-Droid 1.15.6 | 0,01 Mo | The Apache Software License, Version 2.0 |  |
| io.ktor:ktor-client-okhttp-jvm | 2.3.12 | F-Droid 1.23.2 | 0,01 Mo | The Apache Software License, Version 2.0 |  |
| io.ktor:ktor-events-jvm | 2.0.0 | F-Droid 1.15.6 | 0,00 Mo | The Apache Software License, Version 2.0 |  |
| io.ktor:ktor-events-jvm | 2.3.12 | F-Droid 1.23.2 | 0,00 Mo | The Apache Software License, Version 2.0 |  |
| io.ktor:ktor-http-jvm | 2.0.0 | F-Droid 1.15.6 | 0,08 Mo | The Apache Software License, Version 2.0 |  |
| io.ktor:ktor-http-jvm | 2.3.12 | F-Droid 1.23.2 | 0,09 Mo | The Apache Software License, Version 2.0 |  |
| io.ktor:ktor-io-jvm | 2.0.0 | F-Droid 1.15.6 | 0,15 Mo | The Apache Software License, Version 2.0 |  |
| io.ktor:ktor-io-jvm | 2.3.12 | F-Droid 1.23.2 | 0,15 Mo | The Apache Software License, Version 2.0 |  |
| io.ktor:ktor-serialization-jvm | 2.0.0 | F-Droid 1.15.6 | 0,00 Mo | The Apache Software License, Version 2.0 |  |
| io.ktor:ktor-serialization-jvm | 2.3.12 | F-Droid 1.23.2 | 0,00 Mo | The Apache Software License, Version 2.0 |  |
| io.ktor:ktor-utils-jvm | 2.0.0 | F-Droid 1.15.6 | 0,08 Mo | The Apache Software License, Version 2.0 |  |
| io.ktor:ktor-utils-jvm | 2.3.12 | F-Droid 1.23.2 | 0,08 Mo | The Apache Software License, Version 2.0 |  |
| io.ktor:ktor-websocket-serialization-jvm | 2.0.0 | F-Droid 1.15.6 | 0,00 Mo | The Apache Software License, Version 2.0 |  |
| io.ktor:ktor-websocket-serialization-jvm | 2.3.12 | F-Droid 1.23.2 | 0,00 Mo | The Apache Software License, Version 2.0 |  |
| io.ktor:ktor-websockets-jvm | 2.0.0 | F-Droid 1.15.6 | 0,03 Mo | The Apache Software License, Version 2.0 |  |
| io.ktor:ktor-websockets-jvm | 2.3.12 | F-Droid 1.23.2 | 0,03 Mo | The Apache Software License, Version 2.0 |  |
| io.reactivex.rxjava3:rxandroid | 3.0.0 | F-Droid 1.15.6 | 0,01 Mo | The Apache Software License, Version 2.0 |  |
| io.reactivex.rxjava3:rxandroid | 3.0.2 | F-Droid 1.23.2 | 0,01 Mo | The Apache Software License, Version 2.0 |  |
| io.reactivex.rxjava3:rxjava | 3.0.9 | F-Droid 1.15.6 | 1,60 Mo | The Apache Software License, Version 2.0 |  |
| io.reactivex.rxjava3:rxjava | 3.1.9 | F-Droid 1.23.2 | 1,62 Mo | The Apache Software License, Version 2.0 |  |
| io.reactivex:rxjava | 1.1.0 | F-Droid 1.12.1 | 0,50 Mo | The Apache Software License, Version 2.0 |  |
| jakarta.inject:jakarta.inject-api | 2.0.1 | Aurora 4.8.4 | 0,02 Mo | The Apache Software License, Version 2.0 |  |
| javax.inject:javax.inject | 1 | Aurora 4.7.5, Aurora 4.8.4 | 0,01 Mo | The Apache Software License, Version 2.0 |  |
| org.bouncycastle:bcpkix-jdk15on | 1.65 | F-Droid 1.12.1, F-Droid 1.15.6 | 0,56 Mo | Bouncy Castle Licence |  |
| org.bouncycastle:bcpkix-jdk15to18 | 1.71 | F-Droid 1.23.2 | 0,62 Mo | Bouncy Castle Licence |  |
| org.bouncycastle:bcprov-jdk15on | 1.65 | F-Droid 1.12.1, F-Droid 1.15.6 | 3,81 Mo | Bouncy Castle Licence |  |
| org.bouncycastle:bcprov-jdk15to18 | 1.71 | F-Droid 1.23.2 | 3,08 Mo | Bouncy Castle Licence |  |
| org.bouncycastle:bcutil-jdk15to18 | 1.71 | F-Droid 1.23.2 | 0,49 Mo | Bouncy Castle Licence |  |
| org.checkerframework:checker-qual-android | 3.43.0 | F-Droid 1.23.2 | 0,26 Mo | The MIT License |  |
| org.jetbrains.kotlin:kotlin-android-extensions-runtime | 2.1.21 | Aurora 4.7.5 | 0,01 Mo | The Apache License, Version 2.0 |  |
| org.jetbrains.kotlin:kotlin-parcelize-runtime | 2.1.21 | Aurora 4.7.5 | 0,01 Mo | The Apache License, Version 2.0 |  |
| org.jetbrains.kotlin:kotlin-parcelize-runtime | 2.3.21 | Aurora 4.8.4 | 0,01 Mo | Apache-2.0 |  |
| org.jetbrains.kotlin:kotlin-reflect | 2.0.20 | F-Droid 1.23.2 | 0,74 Mo | The Apache License, Version 2.0 |  |
| org.jetbrains.kotlin:kotlin-stdlib-common | 1.6.20 | F-Droid 1.15.6 | 0,30 Mo | The Apache License, Version 2.0 |  |
| org.jetbrains.kotlin:kotlin-stdlib-jdk7 | 1.6.20 | F-Droid 1.15.6 | 0,01 Mo | The Apache License, Version 2.0 |  |
| org.jetbrains.kotlin:kotlin-stdlib-jdk8 | 1.6.20 | F-Droid 1.15.6 | 0,01 Mo | The Apache License, Version 2.0 |  |
| org.jetbrains.kotlin:kotlin-stdlib | 1.6.20 | F-Droid 1.15.6 | 0,22 Mo | The Apache License, Version 2.0 |  |
| org.jetbrains.kotlin:kotlin-stdlib | 2.0.21 | F-Droid 1.23.2 | 0,63 Mo | The Apache License, Version 2.0 |  |
| org.jetbrains.kotlin:kotlin-stdlib | 2.2.0 | Aurora 4.7.5 | 0,70 Mo | The Apache License, Version 2.0 |  |
| org.jetbrains.kotlin:kotlin-stdlib | 2.4.10 | Aurora 4.8.4 | 0,76 Mo | Apache-2.0 |  |
| org.jetbrains.kotlinx:kotlinx-coroutines-android | 1.10.2 | Aurora 4.7.5 | 0,01 Mo | Apache-2.0 |  |
| org.jetbrains.kotlinx:kotlinx-coroutines-android | 1.11.0 | Aurora 4.8.4 | 0,01 Mo | Apache-2.0 |  |
| org.jetbrains.kotlinx:kotlinx-coroutines-android | 1.7.3 | F-Droid 1.23.2 | 0,01 Mo | The Apache Software License, Version 2.0 |  |
| org.jetbrains.kotlinx:kotlinx-coroutines-core-jvm | 1.11.0 | Aurora 4.8.4 | 0,44 Mo | Apache-2.0 |  |
| org.jetbrains.kotlinx:kotlinx-coroutines-core-jvm | 1.6.0 | F-Droid 1.15.6 | 0,37 Mo | The Apache Software License, Version 2.0 |  |
| org.jetbrains.kotlinx:kotlinx-coroutines-core-jvm | 1.7.3 | F-Droid 1.23.2 | 0,40 Mo | The Apache Software License, Version 2.0 |  |
| org.jetbrains.kotlinx:kotlinx-coroutines-core-jvm | 1.8.1 | Aurora 4.7.5 | 0,39 Mo | The Apache Software License, Version 2.0 |  |
| org.jetbrains.kotlinx:kotlinx-coroutines-jdk8 | 1.6.0 | F-Droid 1.15.6 | 0,00 Mo | The Apache Software License, Version 2.0 |  |
| org.jetbrains.kotlinx:kotlinx-coroutines-jdk8 | 1.7.1 | F-Droid 1.23.2 | 0,00 Mo | The Apache Software License, Version 2.0 |  |
| org.jetbrains.kotlinx:kotlinx-coroutines-slf4j | 1.6.0 | F-Droid 1.15.6 | 0,00 Mo | The Apache Software License, Version 2.0 |  |
| org.jetbrains.kotlinx:kotlinx-coroutines-slf4j | 1.7.1 | F-Droid 1.23.2 | 0,00 Mo | The Apache Software License, Version 2.0 |  |
| org.jetbrains.kotlinx:kotlinx-serialization-core-jvm | 1.11.0 | Aurora 4.8.4 | 0,11 Mo | Apache-2.0 |  |
| org.jetbrains.kotlinx:kotlinx-serialization-core-jvm | 1.4.1 | F-Droid 1.23.2 | 0,10 Mo | The Apache Software License, Version 2.0 |  |
| org.jetbrains.kotlinx:kotlinx-serialization-core-jvm | 1.7.3 | Aurora 4.7.5 | 0,11 Mo | The Apache Software License, Version 2.0 |  |
| org.jetbrains.kotlinx:kotlinx-serialization-json-jvm | 1.11.0 | Aurora 4.8.4 | 0,09 Mo | Apache-2.0 |  |
| org.jetbrains.kotlinx:kotlinx-serialization-json-jvm | 1.4.1 | F-Droid 1.23.2 | 0,07 Mo | The Apache Software License, Version 2.0 |  |
| org.jetbrains.kotlinx:kotlinx-serialization-json-jvm | 1.9.0 | Aurora 4.7.5 | 0,09 Mo | Apache-2.0 |  |
| org.jetbrains.skiko:skiko-awt | 0.9.4.2 | Aurora 4.7.5 | 0,32 Mo | The Apache License, Version 2.0 |  |
| org.jetbrains:annotations | 13.0 | F-Droid 1.15.6 | 0,02 Mo | The Apache Software License, Version 2.0 |  |
| org.jetbrains:annotations | 23.0.0 | F-Droid 1.23.2, Aurora 4.7.5, Aurora 4.8.4 | 0,04 Mo | The Apache Software License, Version 2.0 |  |
| org.jmdns:jmdns | 3.5.5 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2 | 0,12 Mo | Apache License, Version 2.0 |  |
| org.jspecify:jspecify | 1.0.0 | Aurora 4.7.5, Aurora 4.8.4 | 0,01 Mo | The Apache License, Version 2.0 |  |
| org.lsposed.hiddenapibypass:hiddenapibypass | 6.1 | Aurora 4.7.5, Aurora 4.8.4 | 0,01 Mo | The Apache Software License, Version 2.0 |  |
| org.nanohttpd:nanohttpd | 2.3.1 | F-Droid 1.12.1, F-Droid 1.15.6, F-Droid 1.23.2 | 0,02 Mo | The BSD 3-Clause License |  |
| org.reactivestreams:reactive-streams | 1.0.3 | F-Droid 1.15.6 | 0,01 Mo | CC0 |  |
| org.reactivestreams:reactive-streams | 1.0.4 | F-Droid 1.23.2 | 0,01 Mo | MIT-0 |  |
| org.slf4j:slf4j-android | 1.7.36 | F-Droid 1.15.6 | 0,01 Mo | MIT License |  |
| org.slf4j:slf4j-api | 1.7.25 | F-Droid 1.12.1 | 0,06 Mo | MIT License |  |
| org.slf4j:slf4j-api | 1.7.36 | F-Droid 1.15.6 | 0,06 Mo | MIT License |  |
| org.slf4j:slf4j-api | 2.0.16 | F-Droid 1.23.2 | 0,08 Mo | MIT License |  |

## Remplacées ou non comptées

- F-Droid 1.12.1 : com.android.support:recyclerview-v7 25.1.0 (remplacé par AndroidX via Jetifier); com.android.support:support-annotations 25.1.0 (remplacé par AndroidX via Jetifier); com.android.support:support-compat 25.1.0 (remplacé par AndroidX via Jetifier); com.android.support:support-core-ui 25.1.0 (remplacé par AndroidX via Jetifier); com.android.support:support-v4 24.1.1 (remplacé par AndroidX via Jetifier)
- F-Droid 1.15.6 : com.android.support:recyclerview-v7 25.1.0 (remplacé par AndroidX via Jetifier); com.android.support:support-annotations 25.1.0 (remplacé par AndroidX via Jetifier); com.android.support:support-compat 25.1.0 (remplacé par AndroidX via Jetifier); com.android.support:support-core-ui 25.1.0 (remplacé par AndroidX via Jetifier); com.android.support:support-v4 24.1.1 (remplacé par AndroidX via Jetifier)
- F-Droid 1.23.2 : org.jetbrains.kotlin:kotlin-stdlib-common 1.9.10 (fusionné dans kotlin-stdlib depuis 1.8); org.jetbrains.kotlin:kotlin-stdlib-jdk7 1.9.10 (fusionné dans kotlin-stdlib depuis 1.8); org.jetbrains.kotlin:kotlin-stdlib-jdk8 1.9.10 (fusionné dans kotlin-stdlib depuis 1.8)
- Aurora 4.7.5 : org.jetbrains.kotlin:kotlin-stdlib-common 1.8.22 (fusionné dans kotlin-stdlib depuis 1.8); org.jetbrains.kotlin:kotlin-stdlib-jdk7 1.8.22 (fusionné dans kotlin-stdlib depuis 1.8); org.jetbrains.kotlin:kotlin-stdlib-jdk8 1.8.22 (fusionné dans kotlin-stdlib depuis 1.8)
