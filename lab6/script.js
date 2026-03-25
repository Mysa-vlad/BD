const { PrismaClient } = require('@prisma/client');
const prisma = new PrismaClient();

async function main() {
// додати review
await prisma.review.create({
data: {
rating: 5,
comment: "Great product!",
product_id: 1
}
});

// отримати продукти з відгуками
const products = await prisma.product.findMany({
include: {
reviews: true
}
});

console.log(products);
}

main();
