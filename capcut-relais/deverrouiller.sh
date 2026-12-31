#!/bin/bash
# Un conteneur recréé change de nom : sans ce nettoyage, Chromium croit son profil utilisé ailleurs et ne démarre pas.
rm -f /config/profil-capcut/Singleton*
