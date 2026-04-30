#include <iostream>

class Expression
{
public:
    virtual double calculate() = 0;
};

class Value : public Expression
{
private:
    double value;

public:
    Value(double value) : value(value) {}

    virtual double calculate()
    {
        return value;
    }
};

class BinaryExpression : public Expression
{
public:
    BinaryExpression(Expression * left, Expression * right) : left(left), right(right) {}
    
protected:
    Expression * left;
    Expression * right;
};

class Divide : public BinaryExpression
{
public:
    Divide(Expression * left, Expression * right) : BinaryExpression(left, right) {}
    virtual double calculate()
    {
        return left->calculate() / right->calculate();
    }
};

class Plus : public BinaryExpression
{
public:
    Plus(Expression * left, Expression * right) : BinaryExpression(left, right) {}
    virtual double calculate()
    {
        return left->calculate() + right->calculate();
    }
};

class Minus : public BinaryExpression
{
public:
    Minus(Expression * left, Expression * right) : BinaryExpression(left, right) {}
    virtual double calculate()
    {
        return left->calculate() - right->calculate();
    }
};

class Mult : public BinaryExpression
{
public:
    Mult(Expression * left, Expression * right) : BinaryExpression(left, right) {}
    virtual double calculate()
    {
        return left->calculate() * right->calculate();
    }
};

int main()
{
    std::cout << (new Mult(new Plus(new Value(5), new Value(6)), new Value(9)))->calculate() << std::endl;
}