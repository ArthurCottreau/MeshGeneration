# MeshGeneration

Une application faite dans Godot (4.6).

#### Fonctionnement

La scène nommée 'main.tscn' expose les mesh qu'on devait générer avec diverses options pour les observer.
Pour modifier les options de création des mesh, il faut ouvrir la scène correspondante dans le dossier 'Scenes/Shapes/' et les modifier à travers les exports dans le Node3D.

#### Information supplémentaire

Lors de la réalisation du TP, j'ai fait les exercices en utilisant SurfaceTools avant de me rendre compte que ce n'était pas la solution idéale et que c'était mieux d'utiliser ArrayMesh. J'ai inclus les deux façons de faire dans le repo, mais en utilisant ArrayMesh dans la scène principale. A l'exception du dernier exercice que je n'ai pas réussi à faire avec ArrayMesh.