{-# LANGUAGE BangPatterns #-}
{-# LANGUAGE EmptyCase #-}
{-# LANGUAGE EmptyDataDecls #-}
{-# LANGUAGE ExistentialQuantification #-}
{-# LANGUAGE NoMonomorphismRestriction #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE PatternSynonyms #-}
{-# LANGUAGE RankNTypes #-}
{-# LANGUAGE ScopedTypeVariables #-}

{-# OPTIONS_GHC -Wno-overlapping-patterns #-}

module MAlonzo.Code.Hello where

import MAlonzo.RTE (coe, erased, AgdaAny, addInt, subInt, mulInt,
                    quotInt, remInt, geqInt, ltInt, eqInt, add64, sub64, mul64, quot64,
                    rem64, lt64, eq64, word64FromNat, word64ToNat)
import qualified MAlonzo.RTE
import qualified Data.Text
import qualified MAlonzo.Code.Agda.Builtin.String

-- Hello.Atom
d_Atom_2 = ()
data T_Atom_2
  = C_constructor_12 MAlonzo.Code.Agda.Builtin.String.T_String_6
                     Integer
-- Hello.Atom.id
d_id_8 :: T_Atom_2 -> MAlonzo.Code.Agda.Builtin.String.T_String_6
d_id_8 v0
  = case coe v0 of
      C_constructor_12 v1 v2 -> coe v1
      _ -> MAlonzo.RTE.mazUnreachableError
-- Hello.Atom.duration
d_duration_10 :: T_Atom_2 -> Integer
d_duration_10 v0
  = case coe v0 of
      C_constructor_12 v1 v2 -> coe v2
      _ -> MAlonzo.RTE.mazUnreachableError
-- Hello.buildCore
d_buildCore_14 :: T_Atom_2
d_buildCore_14
  = coe
      C_constructor_12 (coe ("build_core" :: Data.Text.Text))
      (coe (10 :: Integer))
