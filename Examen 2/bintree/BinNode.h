/**
  *  Bin-tree node C++ interfarce
  *
  *  Author: CI0118 g3 
  *  Date:  2023-ii
  *
 **/

#define STUFF_SIZE 95


class BinNode {

   public:
      BinNode();
      void setKey( double );
      void setLeft( BinNode * );
      void setRight( BinNode * );

      double getKey();
      BinNode * getLeft();
      BinNode * getRight();

   private:
      BinNode * left;
      double key;
      char stuff[ STUFF_SIZE ];
      BinNode * right;

};
