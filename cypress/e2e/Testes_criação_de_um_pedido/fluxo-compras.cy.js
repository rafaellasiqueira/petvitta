describe('Testes de compra - PetVitta', () => {

    /*afterEach(() => {
        cy.pause();
    });*/

    beforeEach(() => {
        cy.viewport(1280, 720);
    });

    function preencherEndereco() {
        cy.get('#btnAdicionarEndereco')
            .click();

        cy.get('#modalAdicionarEditarEndereco')
            .should('have.class', 'active');

        cy.get('#modalAdicionarEditarEndereco [name="tipoEndereco"]')
            .select('Entrega');
        cy.wait(200);

        cy.get('#modalAdicionarEditarEndereco [name="tipoResidencia"]')
            .select('Casa');
        cy.wait(200);

        cy.get('#modalAdicionarEditarEndereco [name="tipoLogradouro"]')
            .select('Rua');
        cy.wait(200);

        cy.get('#modalAdicionarEditarEndereco [name="numero"]')
            .clear()
            .type('123');
        cy.wait(200);

        cy.get('#modalAdicionarEditarEndereco [name="pais"]')
            .clear()
            .type('Brasil');
        cy.wait(200);
    }

    function preencherCartao() {
        cy.get('#btnCadastrarCartao')
            .click();

        cy.get('#modalCadastrarCartao [name="numero"]')
            .clear()
            .type('4111111111111111');
        cy.wait(200);

        cy.get('#modalCadastrarCartao [name="nomeImpresso"]')
            .clear()
            .type('ANA BEATRIZ SOUZA');
        cy.wait(200);

        cy.get('#modalCadastrarCartao [name="bandeira"]')
            .select(1);
        cy.wait(200);

        cy.get('#modalCadastrarCartao [name="codigoSeguranca"]')
            .clear()
            .type('123');
        cy.wait(200);
    }

    function validarToast(mensagem) {
        cy.get('#toast', { timeout: 6000 })
            .should('be.visible')
            .and('contain', mensagem);
    }

    it('RF0033, RF0034, RF0035, RF0036, RF0038 - Deve finalizar a compra com endereço e cartão cadastrados', () => {
        cy.visit('/admin/estoque');

        cy.wait(3000);

        cy.visit('/cliente/carrinho');
        cy.wait(500);

        cy.get('.produto')
            .eq(0)
            .find('.checkbox-produto')
            .click();

        cy.wait(1000);
        cy.get('.btn-finalizar-a-compra')
            .click();
        cy.wait(4000);

        cy.get('.btnAlterarEndereco')
            .click();

        cy.get('#modalAlterarEndereco')
            .should('have.class', 'active');

        cy.get('#modalAlterarEndereco')
            .find('input[name="enderecoSelecionado"]')
            .eq(1)
            .check({ force: true });
        cy.wait(2000);

        cy.get('#btnConfirmarEndereco')
            .click();

        cy.wait(4000);

        cy.get('.cartao-item')
            .contains('.preferencial', 'Preferencial')
            .closest('.cartao-item')
            .find('.checkbox-cartao')
            .check();
        cy.wait(1000);

        cy.get('.cartao-item')
            .contains('.preferencial', 'Preferencial')
            .closest('.cartao-item')
            .find('.campo-valor-cartao input')
            .clear()
            .type('131.81');
        cy.wait(2000);

        cy.get('#btnFinalizarCompra')
            .click();

        cy.wait(6000);

        cy.reload();

        cy.contains("Aprovada").should("be.visible");

        cy.wait(3000)
        cy.visit('/admin/estoque');
    });

    it('RF0035, RF0036 - Deve finalizar a compra com endereço e cartão temporários', () => {
        cy.visit('/admin/estoque');

        cy.wait(3000);

        cy.visit('/cliente/produtos');

        cy.wait(1000);

        cy.get('.produto')
            .eq(0)
            .find('.btn-adicionar-carrinho')
            .click();

        cy.wait(500);
        cy.visit('/cliente/carrinho');
        cy.wait(500);

        cy.get('.produto')
            .eq(0)
            .find('.checkbox-produto')
            .click();

        cy.wait(1000);
        cy.get('.btn-finalizar-a-compra')
            .click();

        cy.get('.btnAlterarEndereco')
            .click();

        cy.get('#modalAlterarEndereco')
            .should('have.class', 'active');

        cy.wait(500);

        preencherEndereco();

        cy.get('#modalAdicionarEditarEndereco [name="nomeIdentificacao"]')
            .clear()
            .type('Casa da mãe');
        cy.wait(200);

        cy.get('#modalAdicionarEditarEndereco [name="cep"]')
            .clear()
            .type('69301-030');
        cy.wait(200);

        cy.wait(1000);

        cy.get('#btnSalvarEndereco')
            .click();

        cy.wait(1000);

        cy.get('.btnAlterarEndereco')
            .click();

        cy.get('#modalAlterarEndereco')
            .should('have.class', 'active');

        cy.get('#modalAlterarEndereco')
            .find('input[name="enderecoSelecionado"]')
            .eq(0)
            .check({ force: true });
        cy.wait(1000);

        cy.get('#btnConfirmarEndereco')
            .click();

        cy.wait(3000);

        preencherCartao();

        cy.get('#btnSalvarCartao')
            .click();

        cy.wait(1000);

        cy.get('.cartao-temporario')
            .find('.checkbox-cartao-temporario')
            .check();
        cy.wait(2000);

        cy.get('.cartao-temporario')
            .find('.campo-valor-cartao input')
            .clear()
            .type('138.00');
        cy.wait(2000);

        cy.get('#btnFinalizarCompra')
            .click();

        cy.wait(6000);

        cy.reload();

        cy.contains("Aprovada").should("be.visible");

        cy.wait(3000)
        cy.visit('/admin/estoque');
    });

    it('RF0035, RF0036, RN0034 - Deve permitir cadastrar um endereço e cartão, vinculá-los ao perfil e realizar pagamento com vários cartões, respeitando o valor mínimo de R$ 10,00 por cartão.', () => {
        cy.visit('/admin/estoque');

        cy.wait(3000);

        cy.visit('/cliente/produtos');

        cy.wait(1000);

        cy.get('.produto')
            .eq(0)
            .find('.btn-adicionar-carrinho')
            .click();

        cy.wait(500);
        cy.visit('/cliente/carrinho');
        cy.wait(500);

        cy.get('.produto')
            .eq(0)
            .find('.checkbox-produto')
            .click();

        cy.wait(1000);
        cy.get('.btn-finalizar-a-compra')
            .click();
        cy.wait(500);

        cy.get('.btnAlterarEndereco')
            .click();

        cy.get('#modalAlterarEndereco')
            .should('have.class', 'active');

        cy.wait(2000);

        preencherEndereco();

        cy.get('#modalAdicionarEditarEndereco [name="nomeIdentificacao"]')
            .clear()
            .type('Casa da vó');
        cy.wait(200);

        cy.get('#modalAdicionarEditarEndereco [name="cep"]')
            .clear()
            .type('88020-120');

        cy.get('#modalAdicionarEditarEndereco [name="salvarNoPerfil"]')
            .check();

        cy.wait(1000);

        cy.get('#btnSalvarEndereco')
            .click();

        cy.wait(1000);

        cy.get('.btnAlterarEndereco')
            .click();

        cy.get('#modalAlterarEndereco')
            .should('have.class', 'active');

        cy.get('#modalAlterarEndereco')
            .find('input[name="enderecoSelecionado"]')
            .eq(2)
            .check({ force: true });
        cy.wait(1000);

        cy.get('#btnConfirmarEndereco')
            .click();

        cy.wait(2000);

        preencherCartao();

        cy.get('#modalCadastrarCartao [name="salvarNoPerfil"]')
            .check();

        cy.get('#btnSalvarCartao')
            .click();

        cy.wait(1000);

        cy.get('#mostrarOutrosCartoes')
            .check();

        cy.get('.cartao-item')
            .contains('.preferencial', 'Preferencial')
            .closest('.cartao-item')
            .find('.checkbox-cartao')
            .check();
        cy.wait(1000);

        cy.get('.cartao-item')
            .contains('.preferencial', 'Preferencial')
            .closest('.cartao-item')
            .find('.campo-valor-cartao input')
            .clear()
            .type('102.01');
        cy.wait(1000);

        cy.get('#outrosCartoes .cartao-item')
            .first()
            .find('.checkbox-cartao')
            .check();
        cy.wait(1000);

        cy.get('#outrosCartoes .cartao-item')
            .first()
            .find('.campo-valor-cartao input')
            .clear()
            .type('9.99');
        cy.wait(1000);

        cy.get('#btnFinalizarCompra')
            .click();

        validarToast('Cada cartão deve pagar no mínimo R$ 10,00.');

        cy.get('#mostrarOutrosCartoes')
            .check();

        cy.get('.cartao-item')
            .contains('.preferencial', 'Preferencial')
            .closest('.cartao-item')
            .find('.checkbox-cartao')
            .check();
        cy.wait(1000);

        cy.get('.cartao-item')
            .contains('.preferencial', 'Preferencial')
            .closest('.cartao-item')
            .find('.campo-valor-cartao input')
            .clear()
            .type('101.99');
        cy.wait(1000);

        cy.get('#outrosCartoes .cartao-item')
            .first()
            .find('.checkbox-cartao')
            .check();
        cy.wait(1000);

        cy.get('#outrosCartoes .cartao-item')
            .first()
            .find('.campo-valor-cartao input')
            .clear()
            .type('10.01');
        cy.wait(1000);

        cy.get('#btnFinalizarCompra')
            .click();

        cy.wait(6000);

        cy.reload();

        cy.contains("Aprovada").should("be.visible");

        cy.wait(3000)
        cy.visit('/admin/estoque');
    });

    it('RF0037, RN0036, RN0033 - Deve ser gerado um cupom de troca quando o valor do cupom supere o valor da compra.', () => {
        cy.visit('/admin/estoque');

        cy.wait(3000);

        cy.visit('/cliente/produtos');

        cy.wait(1000);

        cy.get('.produto')
            .eq(0)
            .find('.btn-adicionar-carrinho')
            .click();

        cy.wait(500);
        cy.visit('/cliente/carrinho');
        cy.wait(500);

        cy.get('.produto')
            .eq(0)
            .find('.checkbox-produto')
            .click();

        cy.wait(1000);

        cy.get('.btn-finalizar-a-compra')
            .click();

        cy.wait(1000);

        cy.get('#btnVerCupons')
            .click();

        cy.wait(1000);

        cy.get('.checkbox-cupom')
            .eq(0)
            .check();

        cy.get('.checkbox-cupom')
            .eq(1)
            .check();

        cy.wait(6000);

        cy.get('.checkbox-cupom')
            .eq(0)
            .uncheck();

        cy.get('.checkbox-cupom')
            .eq(1)
            .check();

        cy.get('.checkbox-cupom')
            .eq(2)
            .check();

        cy.wait(6000);

        cy.get('.checkbox-cupom')
            .eq(2)
            .uncheck();

        cy.get('#btnFecharModalCupom')
            .click();

        cy.get('#btnFinalizarCompra')
            .click();

        cy.wait(6000);

        cy.reload();

        cy.contains("Aprovada").should("be.visible");

        cy.wait(3000)
        cy.visit('/admin/estoque');

    });

    it('RN0035 - Deve permitir a realização da compra utilizando cartão e cupom, mesmo quando o valor a ser pago no cartão for inferior a R$ 10,00.', () => {
        cy.visit('/admin/estoque');

        cy.wait(3000);

        cy.visit('/cliente/produtos');

        cy.wait(1000);

        cy.get('.produto')
            .eq(0)
            .find('.btn-adicionar-carrinho')
            .click();

        cy.get('.produto')
            .eq(1)
            .find('.btn-adicionar-carrinho')
            .click();

        cy.wait(500);
        cy.visit('/cliente/carrinho');
        cy.wait(500);

        cy.get('.produto')
            .eq(0)
            .find('.checkbox-produto')
            .click();

        cy.get('.produto')
            .eq(1)
            .find('.checkbox-produto')
            .click();

        cy.wait(1000);

        cy.get('.btn-finalizar-a-compra')
            .click();

        cy.wait(3000);

        cy.get('#btnVerCupons')
            .click();

        cy.wait(1000);

        cy.get('.checkbox-cupom')
            .eq(1)
            .check();

        cy.wait(2000);

        cy.get('#btnFecharModalCupom')
            .click();

        cy.get('.cartao-item')
            .contains('.preferencial', 'Preferencial')
            .closest('.cartao-item')
            .find('.checkbox-cartao')
            .check();
        cy.wait(2000);

        cy.get('.cartao-item')
            .contains('.preferencial', 'Preferencial')
            .closest('.cartao-item')
            .find('.campo-valor-cartao input')
            .clear()
            .type('9.99');
        cy.wait(3000);

        cy.get('#btnFinalizarCompra')
            .click();

        cy.wait(6000);

        cy.reload();

        cy.contains("Aprovada").should("be.visible");

        cy.wait(3000)
        cy.visit('/admin/estoque');
    });

    it('CT06 - Não deve finalizar sem forma de pagamento', () => {
        cy.visit('/cliente/produtos');

        cy.wait(1000);

        cy.get('.produto')
            .eq(0)
            .find('.btn-adicionar-carrinho')
            .click();

        cy.get('.produto')
            .eq(1)
            .find('.btn-adicionar-carrinho')
            .click();

        cy.wait(500);
        cy.visit('/cliente/carrinho');
        cy.wait(500);

        cy.get('.produto')
            .eq(0)
            .find('.checkbox-produto')
            .click();

        cy.get('.btn-finalizar-a-compra')
            .click();

        cy.wait(3000);

        cy.get('#btnFinalizarCompra')
            .click();
    });

    it('CT07 - Não deve finalizar quando o pagamento for insuficiente', () => {
        cy.visit('/cliente/produtos');

        cy.wait(1000);

        cy.get('.produto')
            .eq(0)
            .find('.btn-adicionar-carrinho')
            .click();

        cy.get('.produto')
            .eq(1)
            .find('.btn-adicionar-carrinho')
            .click();

        cy.wait(500);
        cy.visit('/cliente/carrinho');
        cy.wait(500);

        cy.get('.produto')
            .eq(0)
            .find('.checkbox-produto')
            .click();

        cy.get('.btn-finalizar-a-compra')
            .click();

        cy.get('.cartao-item')
            .contains('.preferencial', 'Preferencial')
            .closest('.cartao-item')
            .find('.checkbox-cartao')
            .check();
        cy.wait(4000);

        cy.get('.cartao-item')
            .contains('.preferencial', 'Preferencial')
            .closest('.cartao-item')
            .find('.campo-valor-cartao input')
            .clear()
            .type('10.00');

        cy.get('#btnFinalizarCompra')
            .click();
    });
});

