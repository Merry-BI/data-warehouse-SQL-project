/*

=================================================================================================
                    Creation de la base de données et des Shémas
=================================================================================================
Ce script crée une nouvelle Base de données nommée DataWarehouse ainsi que 3 schéma à l'interieur de la base de donnée : bronze, silver, gold .





*/



use master; 

Create database DataWarehouse; 

Use DataWarehouse; 

Create Schema bronze;
GO
Create Schema silver;
GO
Create Schema gold;
GO
